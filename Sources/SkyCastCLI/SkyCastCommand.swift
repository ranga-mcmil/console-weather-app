import Foundation
import SkyCastCore

@main
struct SkyCastCommand {

    static func main() async {

        let city = CommandLine.arguments.dropFirst().first
            ?? "Harare"

        let weatherService = OpenMeteoWeatherService()

        do {

            print("Fetching weather for \(city)...\n")

            let location = try await weatherService.searchLocation(
                named: city
            )

            let forecast = try await weatherService.forecast(
                for: location
            )

            let report = WeatherReportFormatter.render(
                location: location,
                forecast: forecast
            )

            print(report)

        } catch {

            print("""
            ❌ Something went wrong.

            \(error.localizedDescription)
            """)
        }
    }
}