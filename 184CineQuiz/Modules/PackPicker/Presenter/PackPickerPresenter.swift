import Foundation

@Observable
final class PackPickerPresenter {
    private let router: PackPickerRouterProtocol
    var packs: [QuestionPackInfo] = QuestionPacksProvider.packInfos

    init(router: PackPickerRouterProtocol) { self.router = router }

    func didSelectPack(_ pack: QuestionPackInfo) {
        router.startPackQuiz(packID: pack.id, name: pack.name)
    }
}

protocol PackPickerRouterProtocol {
    func startPackQuiz(packID: String, name: String)
}

final class PackPickerRouter: PackPickerRouterProtocol {
    private let appRouter: AppRouter
    init(appRouter: AppRouter) { self.appRouter = appRouter }
    func startPackQuiz(packID: String, name: String) {
        appRouter.homePresenter?.startPackQuiz(packID: packID, name: name)
    }
}

enum PackPickerModuleBuilder {
    static func build(appRouter: AppRouter) -> PackPickerPresenter {
        PackPickerPresenter(router: PackPickerRouter(appRouter: appRouter))
    }
}
