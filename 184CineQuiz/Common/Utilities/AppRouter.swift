import SwiftUI

enum AppRoute: Hashable {
    case quiz
    case myQuestions
    case questionCreate
    case questionEdit(UUID)
    case results
    case statistics
    case leaderboard
    case settings
    case gameHistory
    case collections
    case friendSetup
    case packPicker
}

@Observable
final class AppRouter {
    var path = NavigationPath()

    var pendingQuestions: [Question] = []
    var pendingMode: QuizMode = .daily
    var pendingResult: QuizResultData?
    var editingQuestion: Question?
    var homePresenter: HomePresenter?

    func navigateToQuiz(questions: [Question], mode: QuizMode) {
        pendingQuestions = questions
        pendingMode = mode
        path.append(AppRoute.quiz)
    }

    func navigateToMyQuestions() { path.append(AppRoute.myQuestions) }
    func navigateToCreateQuestion() {
        editingQuestion = nil
        path.append(AppRoute.questionCreate)
    }
    func navigateToEditQuestion(_ question: Question) {
        editingQuestion = question
        path.append(AppRoute.questionEdit(question.id))
    }
    func navigateToResults(_ result: QuizResultData) {
        pendingResult = result
        if !path.isEmpty { path.removeLast() }
        path.append(AppRoute.results)
    }
    func navigateToStatistics() { path.append(AppRoute.statistics) }
    func navigateToLeaderboard() { path.append(AppRoute.leaderboard) }
    func navigateToSettings() { path.append(AppRoute.settings) }
    func navigateToGameHistory() { path.append(AppRoute.gameHistory) }
    func navigateToCollections() { path.append(AppRoute.collections) }
    func navigateToFriendSetup() { path.append(AppRoute.friendSetup) }
    func navigateToPackPicker() { path.append(AppRoute.packPicker) }

    func popToRoot() {
        path = NavigationPath()
        clearPending()
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    private func clearPending() {
        pendingQuestions = []
        pendingResult = nil
        editingQuestion = nil
    }
}
