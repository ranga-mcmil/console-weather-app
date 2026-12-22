import Foundation

public protocol HTTPClient: Sendable {

    func get<T: Decodable>(
        _ type: T.Type,
        from url: URL
    ) async throws -> T
}


public struct URLSessionHTTPClient: HTTPClient {

    private let session: URLSession

    public init(session: URLSession = .shared) {
        self.session = session
    }

    public func get<T: Decodable>(
        _ type: T.Type,
        from url: URL
    ) async throws -> T {

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw WeatherError.invalidHTTPResponse
        }

        guard (200..<300).contains(httpResponse.statusCode) else {
            throw WeatherError.unacceptableStatusCode(
                httpResponse.statusCode
            )
        }

        let decoder = JSONDecoder()

        decoder.keyDecodingStrategy = .convertFromSnakeCase

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw WeatherError.decodingFailed(
                error.localizedDescription
            )
        }
    }
}
