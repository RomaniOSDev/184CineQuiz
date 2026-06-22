import Foundation

enum StatisticsModuleBuilder {
    static func build() -> StatisticsPresenter {
        let interactor = StatisticsInteractor()
        let presenter = StatisticsPresenter(interactor: interactor)
        presenter.viewDidLoad()
        return presenter
    }
}
