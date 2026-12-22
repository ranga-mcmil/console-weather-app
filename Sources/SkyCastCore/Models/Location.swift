public struct Location: Decodable {
    public let name: String
    public let country: String
    public let latitude: Double
    public let longitude: Double
    public let admin1: String?
}

struct GeocodingResponse: Decodable {
    let results: [Location]?
}