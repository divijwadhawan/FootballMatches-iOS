# ⚽ Football Matches iOS App

A **beautiful and colorful** iOS app built with SwiftUI that displays upcoming football matches using a FastAPI backend deployed on Render.com. The app features team colors, country flags, and a modern, vibrant design.

## 🎨 Features

- **🌈 Vibrant Design**: Beautiful team colors and gradients throughout the app
- **🏴‍☠️ Country Flags**: Real country flags displayed for each team and competition
- **⚽ Team Branding**: Authentic team colors for major football clubs
- **📱 Modern iOS Design**: Built with SwiftUI for a native iOS experience
- **🔄 Real-time Updates**: Pull-to-refresh functionality
- **📊 Status Tracking**: Visual status indicators with color-coded badges
- **🎯 Detailed Views**: Comprehensive match information with enhanced UI
- **📱 Responsive Design**: Optimized for all iOS devices

## 🎨 Visual Enhancements

### Team Colors & Branding
- **Manchester United**: Red and Gold
- **Liverpool**: Red and White  
- **Arsenal**: Red and White
- **Chelsea**: Blue and White
- **Barcelona**: Red and Gold
- **Real Madrid**: White and Gold
- **Bayern Munich**: Red and White
- **Borussia Dortmund**: Yellow and Black
- **Juventus**: Black and White
- **PSG**: Blue and Gold
- And many more!

### Country Flags
- 🇪🇸 Spain (La Liga)
- 🏴󠁧󠁢󠁥󠁮󠁧󠁿 England (Premier League)
- 🇩🇪 Germany (Bundesliga)
- 🇮🇹 Italy (Serie A)
- 🇫🇷 France (Ligue 1)
- 🇳🇱 Netherlands (Eredivisie)

### Competition Colors
- **Premier League**: Red gradient
- **La Liga**: Gold gradient
- **Bundesliga**: Red gradient
- **Serie A**: Red gradient
- **Ligue 1**: Blue gradient
- **Champions League**: Gold gradient

## 📱 Screenshots

The app includes:
- **🎨 Colorful Match Cards**: Each card features team colors, country flags, and competition branding
- **🏆 Enhanced Detail View**: Comprehensive match information with team colors and flags
- **⚡ Smooth Animations**: Beautiful loading states and transitions
- **🔄 Pull-to-Refresh**: Easy data refresh with visual feedback
- **❌ Error Handling**: User-friendly error messages with retry options
- **📭 Empty States**: Helpful messages when no matches are available

## 🚀 Setup Instructions

### 1. Prerequisites

- Xcode 14.0 or later
- iOS 16.0 or later
- Your FastAPI backend deployed on Render.com

### 2. Configuration

1. Open `FootballMatches/Config/AppConfig.swift`
2. Replace the `apiBaseURL` with your actual Render.com URL:
   ```swift
   static let apiBaseURL = "https://your-actual-app.onrender.com"
   ```

### 3. API Requirements

Your FastAPI backend should have an endpoint that returns match data in the following format:

**Endpoint**: `GET /matches/`

**Response Format**:
```json
[
  {
    "match_id": 1,
    "home_team": "Manchester United",
    "away_team": "Liverpool",
    "match_date": "2025-11-20",
    "time": "20:00",
    "competition": "Premier League",
    "venue": "Old Trafford",
    "match_status": "Scheduled",
    "home_score": null,
    "away_score": null,
    "stadium": "Old Trafford",
    "city": "Manchester",
    "country": "England",
    "referee": "Michael Oliver",
    "season": "2024/2025",
    "attendance": 75000
  }
]
```

### 4. Build and Run

1. Open `FootballMatches.xcodeproj` in Xcode
2. Select your target device or simulator
3. Press `Cmd + R` to build and run the app

## 🏗️ Project Structure

```
FootballMatches/
├── FootballMatchesApp.swift          # App entry point
├── ContentView.swift                 # Main content view
├── Config/
│   └── AppConfig.swift              # App configuration
├── Models/
│   ├── Match.swift                  # Data models
│   └── TeamColors.swift             # Team colors and flags
├── Services/
│   └── APIService.swift             # API service
└── Views/
    ├── MatchCardView.swift          # Colorful match cards
    └── MatchDetailView.swift        # Enhanced detail view
```

## 🎨 Key Design Components

### Team Colors System (`Models/TeamColors.swift`)
- **TeamInfo**: Team colors, country, and branding information
- **TeamColors**: Database of team colors for major clubs
- **CountryFlags**: Country flag emojis for visual appeal
- **CompetitionColors**: Competition-specific color schemes

### Enhanced UI Components
- **MatchCardView**: Beautiful cards with team colors and gradients
- **MatchDetailView**: Comprehensive match information with enhanced design
- **TeamLogoView**: Team logos with authentic colors and country flags
- **StatusBadge**: Color-coded status indicators with gradients

## 🎯 Features

### Match Cards
- Team colors and gradients
- Country flags
- Competition branding
- Status indicators
- Venue information
- Date and time display

### Detail View
- Enhanced team logos with colors
- Country flags
- Match statistics
- Score display (when available)
- Referee information
- Attendance data
- Season information

### Visual Enhancements
- Gradient backgrounds
- Shadow effects
- Rounded corners
- Color-coded status badges
- Animated loading states
- Smooth transitions

## 🔧 Customization

### Adding New Teams
Update `TeamColors.swift` to add new teams:
```swift
"New Team": TeamInfo(
    name: "New Team",
    primaryColor: Color(red: 0.8, green: 0.1, blue: 0.1),
    secondaryColor: Color.white,
    country: "Country",
    countryCode: "CC",
    logo: nil
)
```

### Adding New Countries
Add country flags to the `CountryFlags` struct:
```swift
"CC": "🇨🇨"
```

### Customizing Colors
Modify competition colors in `CompetitionColors`:
```swift
"New League": Color(red: 0.1, green: 0.8, blue: 0.1)
```

## 🎨 Design Philosophy

The app follows modern iOS design principles with:
- **Color Psychology**: Team colors create emotional connections
- **Visual Hierarchy**: Clear information organization
- **Accessibility**: High contrast and readable text
- **Consistency**: Unified design language throughout
- **Performance**: Smooth animations and transitions

## 🚀 Future Enhancements

- **Live Scores**: Real-time score updates
- **Push Notifications**: Match reminders
- **Favorites**: Save favorite teams
- **Search & Filter**: Find specific matches
- **Team Statistics**: Historical data
- **Social Features**: Share match results

## 📄 License

This project is open source and available under the MIT License.

---

**⚽ Enjoy your colorful football experience!** 🎨 