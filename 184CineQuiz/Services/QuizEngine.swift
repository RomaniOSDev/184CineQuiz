import Foundation

final class QuizEngine {
    private(set) var questions: [Question] = []
    private(set) var currentIndex: Int = 0
    private(set) var score: Int = 0
    private(set) var isComplete: Bool = false
    private(set) var answerResults: [Bool] = []
    private var hasAnsweredCurrent = false

    func startQuiz(with questions: [Question]) {
        self.questions = questions
        currentIndex = 0
        score = 0
        isComplete = questions.isEmpty
        answerResults = []
        hasAnsweredCurrent = false
    }

    func getCurrentQuestion() -> Question? {
        guard currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }

    @discardableResult
    func selectAnswer(at index: Int) -> Bool {
        guard !hasAnsweredCurrent, let question = getCurrentQuestion() else { return false }
        hasAnsweredCurrent = true
        let isCorrect = index == question.correctOptionIndex
        if isCorrect { score += 1 }
        answerResults.append(isCorrect)
        return isCorrect
    }

    func nextQuestion() {
        guard hasAnsweredCurrent else { return }
        currentIndex += 1
        hasAnsweredCurrent = false
        if currentIndex >= questions.count {
            isComplete = true
        }
    }

    func markTimeoutAsWrong() {
        guard !hasAnsweredCurrent, getCurrentQuestion() != nil else { return }
        hasAnsweredCurrent = true
        answerResults.append(false)
    }

    func getProgress() -> (current: Int, total: Int) {
        (min(currentIndex + 1, max(questions.count, 1)), max(questions.count, 1))
    }

    func getScore() -> Int { score }

    func getResults() -> [(Question, Bool)] {
        zip(questions, answerResults).map { ($0.0, $0.1) }
    }
}
