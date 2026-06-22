import Foundation

@MainActor
@Observable
final class QuizPresenter {
    private let interactor: QuizInteractorProtocol
    private let router: QuizRouterProtocol
    private let statisticsRepository: StatisticsRepository
    private let settingsRepository: SettingsRepository

    let mode: QuizMode
    let startDate: Date
    let friendSetup: FriendGameSetup?

    var currentQuestion: Question?
    var progress: (current: Int, total: Int) = (1, 1)
    var score: Int = 0
    var selectedIndex: Int?
    var isAnswerLocked = false
    var showHint = false
    var timeRemaining: Int = 15
    var friendPlayerIndex = 0
    var friendScores: [Int] = []
    var showPassPhoneOverlay = false
    var passPhonePlayerName = ""

    private var timerTask: Task<Void, Never>?
    private var hintTask: Task<Void, Never>?
    private var advanceTask: Task<Void, Never>?
    private var settings: AppSettings = .default

    init(
        interactor: QuizInteractorProtocol,
        router: QuizRouterProtocol,
        statisticsRepository: StatisticsRepository,
        settingsRepository: SettingsRepository = SettingsRepository(),
        questions: [Question],
        mode: QuizMode
    ) {
        self.interactor = interactor
        self.router = router
        self.statisticsRepository = statisticsRepository
        self.settingsRepository = settingsRepository
        self.mode = mode
        self.startDate = Date()
        if case .friend(let setup) = mode {
            self.friendSetup = setup
            self.friendScores = Array(repeating: 0, count: setup.playerNames.count)
        } else {
            self.friendSetup = nil
        }
        interactor.start(with: questions)
    }

    func cleanup() {
        timerTask?.cancel()
        timerTask = nil
        hintTask?.cancel()
        hintTask = nil
        advanceTask?.cancel()
        advanceTask = nil
    }

    func viewDidLoad() {
        settings = settingsRepository.load()
        timeRemaining = settings.timerDuration
        updateUI()
        startTimer()
        scheduleHint()
    }

    func dismissPassPhone() {
        showPassPhoneOverlay = false
        resetQuestionState()
        updateUI()
        startTimer()
        scheduleHint()
    }

    func updateUI() {
        currentQuestion = interactor.getCurrentQuestion()
        progress = interactor.getProgress()
        score = interactor.getScore()
    }

    func didSelectOption(at index: Int) {
        guard !isAnswerLocked, !showPassPhoneOverlay else { return }
        isAnswerLocked = true
        selectedIndex = index
        stopTimer()

        let isCorrect = interactor.selectAnswer(at: index)
        handleAnswerFeedback(isCorrect: isCorrect)

        if isSurvivalMode, !isCorrect {
            scheduleFinish(delay: 1.5)
            return
        }

        scheduleAdvance()
    }

    func didTimeout() {
        guard !isAnswerLocked, !showPassPhoneOverlay else { return }
        isAnswerLocked = true
        interactor.markTimeout()
        handleAnswerFeedback(isCorrect: false)

        if isSurvivalMode {
            scheduleFinish(delay: 1.5)
            return
        }

        scheduleAdvance()
    }

    private var isSurvivalMode: Bool {
        if case .survival = mode { return true }
        return false
    }

    private var isFriendMode: Bool {
        if case .friend = mode { return true }
        return false
    }

    private func handleAnswerFeedback(isCorrect: Bool) {
        if isCorrect {
            FeedbackService.shared.playCorrect()
            FeedbackService.shared.hapticSuccess()
        } else {
            FeedbackService.shared.playWrong()
            FeedbackService.shared.hapticError()
        }

        if isFriendMode, isCorrect {
            friendScores[friendPlayerIndex] += 1
        }
    }

    private func scheduleAdvance() {
        advanceTask?.cancel()
        advanceTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            guard !Task.isCancelled else { return }
            advanceToNext()
        }
    }

    private func scheduleFinish(delay: TimeInterval) {
        advanceTask?.cancel()
        advanceTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
            guard !Task.isCancelled else { return }
            finishQuiz()
        }
    }

    private func advanceToNext() {
        interactor.nextQuestion()
        if interactor.isQuizComplete() {
            finishQuiz()
            return
        }

        if isFriendMode, let setup = friendSetup {
            let previousPlayer = friendPlayerIndex
            friendPlayerIndex = (friendPlayerIndex + 1) % setup.playerNames.count
            if friendPlayerIndex != previousPlayer {
                passPhonePlayerName = setup.playerNames[friendPlayerIndex]
                showPassPhoneOverlay = true
                stopTimer()
                return
            }
        }

        resetQuestionState()
        updateUI()
        startTimer()
        scheduleHint()
    }

    private func finishQuiz() {
        cleanup()

        let results = interactor.getResults()
        let questions = results.map(\.0)
        let answerResults = results.map(\.1)
        let finalScore = interactor.getScore()

        var friendResult: FriendGameResult?
        if let setup = friendSetup {
            let maxScore = friendScores.max() ?? 0
            let winners = setup.playerNames.enumerated()
                .filter { friendScores[$0.offset] == maxScore }
                .map(\.element)
            friendResult = FriendGameResult(
                playerNames: setup.playerNames,
                scores: friendScores,
                winnerNames: winners,
                isTournament: setup.style == .tournament,
                isTie: winners.count > 1
            )
        }

        var survivalStreak: Int?
        if isSurvivalMode {
            survivalStreak = finalScore
        }

        let resultData = QuizResultData(
            questions: questions,
            answerResults: answerResults,
            score: finalScore,
            total: questions.count,
            mode: mode,
            duration: Date().timeIntervalSince(startDate),
            startDate: startDate,
            friendResult: friendResult,
            survivalStreak: survivalStreak
        )

        statisticsRepository.recordGameResult(result: resultData)
        router.navigateToResults(resultData)
    }

    private func resetQuestionState() {
        selectedIndex = nil
        isAnswerLocked = false
        showHint = false
        timeRemaining = settings.timerDuration
        hintTask?.cancel()
    }

    private func stopTimer() {
        timerTask?.cancel()
        timerTask = nil
    }

    private func startTimer() {
        stopTimer()
        guard settings.timerEnabled else { return }
        timeRemaining = settings.timerDuration
        timerTask = Task { @MainActor in
            while timeRemaining > 0, !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                guard !Task.isCancelled else { return }
                timeRemaining -= 1
            }
            if !Task.isCancelled, !isAnswerLocked, !showPassPhoneOverlay {
                didTimeout()
            }
        }
    }

    private func scheduleHint() {
        hintTask?.cancel()
        guard settings.hintsEnabled, currentQuestion?.hint != nil else { return }
        hintTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: 5_000_000_000)
            guard !Task.isCancelled else { return }
            showHint = true
        }
    }

    func optionState(for index: Int) -> OptionButtonView.OptionState {
        guard let question = currentQuestion else { return .normal }
        guard isAnswerLocked else { return .normal }
        if index == question.correctOptionIndex { return .correct }
        if index == selectedIndex { return .wrong }
        return .normal
    }

    var currentPlayerName: String? {
        guard let setup = friendSetup else { return nil }
        return setup.playerNames[safe: friendPlayerIndex]
    }

    var navigationTitle: String {
        mode.displayTitle
    }
}

private extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
