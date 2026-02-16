import Foundation

struct Earthquake: Codable {
    let id: String
    let properties: Properties
    let geometry: Geometry
    
    struct Properties: Codable {
        let mag: Double?
        let place: String?
        let time: Int64
        let updated: Int64?
        let url: String?
        let detail: String?
        let title: String?
        
        var magnitude: Double {
            return mag ?? 0.0
        }
    }
    
    struct Geometry: Codable {
        let type: String
        let coordinates: [Double]
        
        var longitude: Double {
            return coordinates.count > 0 ? coordinates[0] : 0.0
        }
        
        var latitude: Double {
            return coordinates.count > 1 ? coordinates[1] : 0.0
        }
        
        var depth: Double {
            return coordinates.count > 2 ? coordinates[2] : 0.0
        }
    }
}

struct EarthquakeResponse: Codable {
    let type: String
    let metadata: Metadata
    let features: [Earthquake]
    
    struct Metadata: Codable {
        let generated: Int64?
        let url: String?
        let title: String?
        let status: Int?
        let api: String?
        let count: Int?
    }
}
