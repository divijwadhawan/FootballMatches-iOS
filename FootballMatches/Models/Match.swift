import Foundation

// MARK: - Match Model (Updated to match actual API)
struct Match: Codable, Identifiable {
    let id: Int
    let homeTeam: String
    let awayTeam: String
    let date: String
    let time: String?
    let competition: String
    let venue: String?
    let status: MatchStatus
    let homeScore: Int?
    let awayScore: Int?
    let stadium: String
    let city: String
    let country: String
    let referee: String
    let season: String
    let attendance: Int?
    
    enum CodingKeys: String, CodingKey {
        case id = "match_id"
        case homeTeam = "home_team"
        case awayTeam = "away_team"
        case date = "match_date"
        case time
        case competition
        case venue
        case status = "match_status"
        case homeScore = "home_score"
        case awayScore = "away_score"
        case stadium
        case city
        case country
        case referee
        case season
        case attendance
    }
    
    // Computed property to get formatted time
    var formattedTime: String {
        // Since the API doesn't provide time, we'll show "TBD" or use a default
        return time ?? "TBD"
    }
    
    // Computed property to get venue (stadium + city)
    var fullVenue: String {
        return "\(stadium), \(city)"
    }
}

// MARK: - Match Status (Updated to match actual API values)
enum MatchStatus: String, Codable, CaseIterable {
    case scheduled = "Scheduled"
    case ongoing = "Ongoing"
    case finished = "Finished"
    case postponed = "Postponed"
    case cancelled = "Cancelled"
    
    var displayName: String {
        switch self {
        case .scheduled:
            return "Scheduled"
        case .ongoing:
            return "Live"
        case .finished:
            return "Finished"
        case .postponed:
            return "Postponed"
        case .cancelled:
            return "Cancelled"
        }
    }
    
    var color: String {
        switch self {
        case .scheduled:
            return "blue"
        case .ongoing:
            return "red"
        case .finished:
            return "green"
        case .postponed:
            return "orange"
        case .cancelled:
            return "gray"
        }
    }
} 
