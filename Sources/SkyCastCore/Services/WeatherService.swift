import Foundation

public protocol WeatherService: Sendable {

    func searchLocation(named name: String) async throws -> Location

    func forecast(for location: Location) async throws -> ForecastResponse
}


public struct OpenMeteoWeatherService: WeatherService {

    private let httpClient: any HTTPClient

    public init(httpClient: any HTTPClient = URLSessionHTTPClient()) {
        self.httpClient = httpClient
    }

    public func searchLocation(
        named name: String
    ) async throws -> Location {

        var components = URLComponents(
            string: "https://geocoding-api.open-meteo.com/v1/search"
        )

        components?.queryItems = [
            URLQueryItem(name: "name", value: name),
            URLQueryItem(name: "count", value: "1"),
            URLQueryItem(name: "language", value: "en"),
            URLQueryItem(name: "format", value: "json")
        ]

        guard let url = components?.url else {
            throw WeatherError.invalidURL
        }

        let response = try await httpClient.get(
            GeocodingResponse.self,
            from: url
        )

        guard let location = response.results?.first else {
            throw WeatherError.locationNotFound(name)
        }

        return location
    }

    public func forecast(
        for location: Location
    ) async throws -> ForecastResponse {

        var components = URLComponents(
            string: "https://api.open-meteo.com/v1/forecast"
        )

        components?.queryItems = [

            URLQueryItem(
                name: "latitude",
                value: String(location.latitude)
            ),

            URLQueryItem(
                name: "longitude",
                value: String(location.longitude)
            ),

            URLQueryItem(
                name: "current",
                value: """
                temperature_2m,relative_humidity_2m,\
                apparent_temperature,is_day,precipitation,\
                weather_code,wind_speed_10m
                """
            ),

            URLQueryItem(
                name: "daily",
                value: """
                weather_code,temperature_2m_max,temperature_2m_min
                """
            ),

            URLQueryItem(name: "timezone", value: "auto"),

            URLQueryItem(name: "forecast_days", value: "5"),

            URLQueryItem(name: "temperature_unit", value: "celsius"),

            URLQueryItem(name: "wind_speed_unit", value: "kmh")
        ]

        guard let url = components?.url else {
            throw WeatherError.invalidURL
        }

        return try await httpClient.get(
            ForecastResponse.self,
            from: url
        )
    }
}