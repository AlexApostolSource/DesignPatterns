import XCTest
@testable import DesignPatterns

final class FacadeTests: XCTestCase {
    func testLoadsOnceWhenNotLoaded() async {
        let interactor = InteractorSpy()
        let sut = AppStateManager(state: .notLoaded, interactor: interactor)

        await sut.startLoadingIfNeeded()
        await sut.startLoadingIfNeeded()

        let state = await sut.state
        let calls = await interactor.calls
        XCTAssertEqual(state, .loaded)
        XCTAssertEqual(calls, 1)
    }

    func testCanRetryAfterAnError() async {
        let interactor = InteractorSpy(failures: 1)
        let sut = AppStateManager(state: .notLoaded, interactor: interactor)

        await sut.startLoadingIfNeeded()
        let failed = await sut.state
        await sut.startLoadingIfNeeded()
        let recovered = await sut.state

        XCTAssertEqual(failed, .errorLoading)
        XCTAssertEqual(recovered, .loaded)
    }

    func testDoesNothingWhileLoading() async {
        let interactor = InteractorSpy()
        let sut = AppStateManager(state: .loading, interactor: interactor)

        await sut.startLoadingIfNeeded()

        let calls = await interactor.calls
        XCTAssertEqual(calls, 0)
    }
}

private actor InteractorSpy: AppLoaderInteractor {
    private(set) var calls = 0
    private var failures: Int

    init(failures: Int = 0) {
        self.failures = failures
    }

    func loadApp() async throws {
        calls += 1
        if failures > 0 {
            failures -= 1
            throw URLError(.notConnectedToInternet)
        }
    }
}
