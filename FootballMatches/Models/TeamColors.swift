import SwiftUI

// MARK: - Team Colors and Information
struct TeamInfo {
    let name: String
    let primaryColor: Color
    let secondaryColor: Color
    let country: String
    let countryCode: String
    let logo: String?
}

// MARK: - Team Colors Database
class TeamColors {
    static let shared = TeamColors()
    
    private let teamDatabase: [String: TeamInfo] = [
        // Premier League Teams
        "Manchester United": TeamInfo(
            name: "Manchester United",
            primaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
            secondaryColor: Color(red: 0.9, green: 0.8, blue: 0.1),
            country: "England",
            countryCode: "GB-ENG",
            logo: nil
        ),
        "Liverpool": TeamInfo(
            name: "Liverpool",
            primaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
            secondaryColor: Color.white,
            country: "England",
            countryCode: "GB-ENG",
            logo: nil
        ),
        "Arsenal": TeamInfo(
            name: "Arsenal",
            primaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
            secondaryColor: Color.white,
            country: "England",
            countryCode: "GB-ENG",
            logo: nil
        ),
        "Chelsea": TeamInfo(
            name: "Chelsea",
            primaryColor: Color(red: 0.0, green: 0.2, blue: 0.8),
            secondaryColor: Color.white,
            country: "England",
            countryCode: "GB-ENG",
            logo: nil
        ),
        "Man City": TeamInfo(
            name: "Man City",
            primaryColor: Color(red: 0.1, green: 0.6, blue: 0.8),
            secondaryColor: Color.white,
            country: "England",
            countryCode: "GB-ENG",
            logo: nil
        ),
        
        // La Liga Teams
        "Barcelona": TeamInfo(
            name: "Barcelona",
            primaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
            secondaryColor: Color(red: 0.9, green: 0.8, blue: 0.1),
            country: "Spain",
            countryCode: "ES",
            logo: nil
        ),
        "Real Madrid": TeamInfo(
            name: "Real Madrid",
            primaryColor: Color.white,
            secondaryColor: Color(red: 0.9, green: 0.8, blue: 0.1),
            country: "Spain",
            countryCode: "ES",
            logo: nil
        ),
        
        // Bundesliga Teams
        "FC Bayern Munich": TeamInfo(
            name: "FC Bayern Munich",
            primaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
            secondaryColor: Color.white,
            country: "Germany",
            countryCode: "DE",
            logo: nil
        ),
        "Borussia Dortmund": TeamInfo(
            name: "Borussia Dortmund",
            primaryColor: Color(red: 0.9, green: 0.8, blue: 0.1),
            secondaryColor: Color.black,
            country: "Germany",
            countryCode: "DE",
            logo: nil
        ),
        
        // Serie A Teams
        "Juventus": TeamInfo(
            name: "Juventus",
            primaryColor: Color.black,
            secondaryColor: Color.white,
            country: "Italy",
            countryCode: "IT",
            logo: nil
        ),
        "AC Milan": TeamInfo(
            name: "AC Milan",
            primaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
            secondaryColor: Color.black,
            country: "Italy",
            countryCode: "IT",
            logo: nil
        ),
        
        // Ligue 1 Teams
        "PSG": TeamInfo(
            name: "PSG",
            primaryColor: Color(red: 0.1, green: 0.1, blue: 0.8),
            secondaryColor: Color(red: 0.9, green: 0.8, blue: 0.1),
            country: "France",
            countryCode: "FR",
            logo: nil
        ),
        
        // Other Teams
        "Ajax": TeamInfo(
            name: "Ajax",
            primaryColor: Color.white,
            secondaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
            country: "Netherlands",
            countryCode: "NL",
            logo: nil
        )
    ]
    
    func getTeamInfo(for teamName: String) -> TeamInfo {
        return teamDatabase[teamName] ?? TeamInfo(
            name: teamName,
            primaryColor: Color.gray,
            secondaryColor: Color.white,
            country: "Unknown",
            countryCode: "UN",
            logo: nil
        )
    }
    
    func getTeamColors(for teamName: String) -> (primary: Color, secondary: Color) {
        let info = getTeamInfo(for: teamName)
        return (primary: info.primaryColor, secondary: info.secondaryColor)
    }
}

// MARK: - Country Flag Emojis
struct CountryFlags {
    static let flags: [String: String] = [
        "GB-ENG": "🏴󠁧󠁢󠁥󠁮󠁧󠁿",
        "ES": "🇪🇸",
        "DE": "🇩🇪",
        "IT": "🇮🇹",
        "FR": "🇫🇷",
        "NL": "🇳🇱",
        "UN": "🏳️"
    ]
    
    static func getFlag(for countryCode: String) -> String {
        return flags[countryCode] ?? "🏳️"
    }
}

// MARK: - Competition Colors
struct CompetitionColors {
    static let colors: [String: Color] = [
        "Premier League": Color(red: 0.8, green: 0.1, blue: 0.1),
        "La Liga": Color(red: 0.9, green: 0.8, blue: 0.1),
        "Bundesliga": Color(red: 0.8, green: 0.1, blue: 0.1),
        "Serie A": Color(red: 0.8, green: 0.1, blue: 0.1),
        "Ligue 1": Color(red: 0.1, green: 0.1, blue: 0.8),
        "Champions League": Color(red: 0.9, green: 0.8, blue: 0.1)
    ]
    
    static func getColor(for competition: String) -> Color {
        return colors[competition] ?? Color.blue
    }
} 