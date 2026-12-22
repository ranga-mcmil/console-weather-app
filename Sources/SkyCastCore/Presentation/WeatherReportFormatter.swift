import Foundation

public enum WeatherReportFormatter {

    public static func render(
        location: Location,
        forecast: ForecastResponse
    ) -> String {

        let current = forecast.current

        let condition = WeatherCondition(
            code: current.weatherCode
        )

        let region = location.admin1.map {
            ", \($0)"
        } ?? ""

        let forecastRows = forecast.daily.days.map { day in

            let high = Int(day.high.rounded())
            let low = Int(day.low.rounded())

            return """
              \(day.date)  \(day.condition.symbol) \
              \(day.condition.title)  \(high)° / \(low)°
            """
        }

        let forecastText = forecastRows.joined(
            separator: "\n"
        )

        return """
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                     SKYCAST 🌤️
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

          LOCATION
          \(location.name)\(region), \(location.country)

          CURRENT CONDITIONS
          \(Int(current.temperature2M.rounded()))°C  \
        \(condition.symbol) \(condition.title)

          Feels like: \(Int(current.apparentTemperature.rounded()))°C
          Humidity:   \(current.relativeHumidity2M)%
          Wind:       \(Int(current.windSpeed10M.rounded())) km/h

        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                   FIVE DAY FORECAST
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

        \(forecastText)

        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        """
    }
}