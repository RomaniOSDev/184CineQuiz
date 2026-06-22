import Foundation

protocol QuizInteractorProtocol {
    func getCurrentQuestion() -> Question?
    func selectAnswer(at index: Int) -> Bool
    func nextQuestion()
    func isQuizComplete() -> Bool
    func getProgress() -> (current: Int, total: Int)
    func getScore() -> Int
    func getResults() -> [(Question, Bool)]
    func markTimeout()
    func start(with questions: [Question])
}

final class QuizInteractor: QuizInteractorProtocol {
    private let engine = QuizEngine()

    func start(with questions: [Question]) {
        engine.startQuiz(with: questions)
    }

    func getCurrentQuestion() -> Question? { engine.getCurrentQuestion() }

    func selectAnswer(at index: Int) -> Bool { engine.selectAnswer(at: index) }

    func nextQuestion() { engine.nextQuestion() }

    func isQuizComplete() -> Bool { engine.isComplete }

    func getProgress() -> (current: Int, total: Int) { engine.getProgress() }

    func getScore() -> Int { engine.getScore() }

    func getResults() -> [(Question, Bool)] { engine.getResults() }

    func markTimeout() { engine.markTimeoutAsWrong() }
}
