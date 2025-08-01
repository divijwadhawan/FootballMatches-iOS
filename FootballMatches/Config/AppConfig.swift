import Foundation

struct AppConfig {
    // MARK: - API Configuration
    static let apiBaseURL = "https://sportshopwebservice-2.onrender.com" // Replace with your actual Render.com URL
    
    // MARK: - API Endpoints
    static let upcomingMatchesEndpoint = "/matches"
    
    // MARK: - App Settings
    static let matchesLimit = 20
    static let refreshInterval: TimeInterval = 300 // 5 minutes
    
    // MARK: - UI Settings
    static let cardCornerRadius: CGFloat = 12
    static let cardShadowRadius: CGFloat = 4
    static let cardShadowOpacity: Double = 0.1
    
    // MARK: - Colors
    struct Colors {
        static let primary = "blue"
        static let secondary = "gray"
        static let success = "green"
        static let warning = "orange"
        static let error = "red"
    }
} 
