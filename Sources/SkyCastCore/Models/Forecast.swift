public struct ForecastResponse: Decodable {
    public let current: CurrentConditions
    public let daily: DailyForecast
}

public struct CurrentConditions: Decodable {
    public let time: String
    public let temperature2M: Double
    public let relativeHumidity2M: Int
    public let apparentTemperature: Double
    public let isDay: Int
    public let precipitation: Double
    public let weatherCode: Int
    public let windSpeed10M: Double
}

public struct DailyForecast: Decodable {
    public let time: [String]
    public let weatherCode: [Int]
    public let temperature2MMax: [Double]
    public let temperature2MMin: [Double]

    public var days: [ForecastDay] {
        zip(
            time,
            zip(
                weatherCode,
                zip(temperature2MMax, temperature2MMin)
            )
        ).map { item in

            let (date, values) = item
            let (code, temperatures) = values

            return ForecastDay(
                date: date,
                condition: WeatherCondition(code: code),
                high: temperatures.0,
                low: temperatures.1
            )
        }
    }
}

public struct ForecastDay {
    public let date: String
    public let condition: WeatherCondition
    public let high: Double
    public let low: Double
}