import Foundation

class EarthquakeService {
    static let shared = EarthquakeService()
    private let apiClient = APIClient.shared
    
    private init() {}
    
    func fetchEarthquakes(completion: @escaping (Result<EarthquakeResponse, Error>) -> Void) {
        let parameters: [String: String] = [
            "format": Constants.queryFormat,
            "limit": Constants.queryLimit,
            "orderby": Constants.queryOrderBy
        ]
        
        apiClient.request(endpoint: "query", parameters: parameters, completion: completion)
    }
}
