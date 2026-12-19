import XCTest
@testable import DesignPatterns

final class BuilderTests: XCTestCase {
    func testDirectorBuildsCompleteHouse() {
        let house = HouseDirector(builder: MyAwesomeHouseBuilder()).constructHouse()

        XCTAssertEqual(house.doors, 2)
        XCTAssertEqual(house.windows, 10)
        XCTAssertEqual(house.roof, "Gabled")
        XCTAssertTrue(house.garage)
    }
}
