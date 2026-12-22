import XCTest
@testable import SkyCastCore

final class WeatherConditionTests: XCTestCase {

    func testClearSkyCode() {

        let condition = WeatherCondition(code: 0)

        XCTAssertEqual(condition, .clearSky)
    }

    func testRainCode() {

        let condition = WeatherCondition(code: 61)

        XCTAssertEqual(condition, .rain)
    }

    func testThunderstormCode() {

        let condition = WeatherCondition(code: 95)

        XCTAssertEqual(condition, .thunderstorm)
    }

    func testUnknownCode() {

        let condition = WeatherCondition(code: 999)

        XCTAssertEqual(condition, .unknown)
    }
}