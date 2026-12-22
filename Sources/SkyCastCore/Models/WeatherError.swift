import Foundation

public enum WeatherError: Error, LocalizedError {

    case invalidURL
    case invalidHTTPResponse
    case unacceptableStatusCode(Int)
    case locationNotFound(String)
    case decodingFailed(String)

    public var errorDescription: String? {

        switch self {

        case .invalidURL:
            "The API URL could not be created."

        case .invalidHTTPResponse:
            "The server returned an invalid response."

        case .unacceptableStatusCode(let code):
            "The server returned HTTP \(code)."

        case .locationNotFound(let city):
            "Could not find a location matching \(city)."

        case .decodingFailed(let reason):
            "Could not decode weather data: \(reason)"
        }
    }
}