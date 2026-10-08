# Setup and API contract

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


## Service dependency

The configured URL is an external Render service. Its repository was removed from this GitHub account during cleanup; service availability is not established by that deletion. Provide a compatible backend to run the client. `APIService` does not currently validate HTTP status before decoding.
