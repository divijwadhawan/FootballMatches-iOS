# Architecture

`FootballMatchesApp` loads the SwiftUI interface. `APIService` publishes matches, loading state and error text. Combine uses `URLSession.dataTaskPublisher` to retrieve JSON and decode `[Match]`, then delivers updates on the main thread.

`Config` holds API and display settings; `Models` holds match/team types; `Services` performs requests; `Views` renders cards and details. `Assets.xcassets` contains application resources. Existing Xcode source paths are retained.
