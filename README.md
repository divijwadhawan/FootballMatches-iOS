# Football Matches for iOS

A SwiftUI app that requests upcoming football matches from an external REST API and displays match cards and details.

**Status:** implemented mobile client prototype. Backend source is not included; the configured service's current availability is unverified.

## Demo
See [demo steps](docs/demo.md). Preview mock data is defined in `APIService.swift`; it is not a complete offline runtime mode.

## Implemented features
- Match list and detail views.
- Team/competition color metadata and country flags.
- Loading, error and empty states; refresh support.

## Architecture and stack
SwiftUI views → APIService/Combine → URLSession → external JSON API.
Source is organized into `Config/`, `Models/`, `Services/` and `Views/`.

## Quick start
1. Open `FootballMatches.xcodeproj` in Xcode.
2. Configure signing and select a supported simulator or device.
3. Set `apiBaseURL` in `FootballMatches/Config/AppConfig.swift` to a compatible backend.
4. Build and run. The client requests `GET /matches/`.

See [setup and API contract](docs/setup.md).

## Project scope and attribution
This repository demonstrates a native sports-data client and API integration. It does not contain the server or provide a live-score feed.

## Validation and limitations
Test targets are included; no Xcode build or simulator tests were executed during this restructuring. Live scores, favorites, notifications and search are planned features, not claims of current behavior. No accessibility or performance audit is claimed.

## Documentation and license
[Architecture](docs/architecture.md) · [Setup](docs/setup.md) · [Demo](docs/demo.md)

The previous README claimed MIT licensing, but no licence file is present. A licence decision and file are needed before describing the project as MIT licensed.
