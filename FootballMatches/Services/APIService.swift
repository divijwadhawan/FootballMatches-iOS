import Foundation
import Combine

class APIService: ObservableObject {
    private let baseURL = AppConfig.apiBaseURL
    
    @Published var matches: [Match] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var cancellables = Set<AnyCancellable>()
    
    func fetchUpcomingMatches() {
        isLoading = true
        errorMessage = nil
        
        let urlString = "\(baseURL)\(AppConfig.upcomingMatchesEndpoint)/"
        
        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL: \(urlString)"
            isLoading = false
            return
        }
        
        URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [Match].self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] matches in
                    self?.matches = matches
                }
            )
            .store(in: &cancellables)
    }
    
    func refreshMatches() {
        fetchUpcomingMatches()
    }
}

// MARK: - Mock Data for Preview
extension APIService {
    static func mockData() -> [Match] {
        return [
            Match(
                id: 1,
                homeTeam: "Manchester United",
                awayTeam: "Liverpool",
                date: "2024-01-15",
                time: "20:00",
                competition: "Premier League",
                venue: "Old Trafford",
                status: .scheduled,
                homeScore: nil,
                awayScore: nil,
                stadium: "Old Trafford",
                city: "Manchester",
                country: "England",
                referee: "Michael Oliver",
                season: "2024/2025",
                attendance: 75000
            ),
            Match(
                id: 2,
                homeTeam: "Arsenal",
                awayTeam: "Chelsea",
                date: "2024-01-16",
                time: "19:45",
                competition: "Premier League",
                venue: "Emirates Stadium",
                status: .scheduled,
                homeScore: nil,
                awayScore: nil,
                stadium: "Emirates Stadium",
                city: "London",
                country: "England",
                referee: "Anthony Taylor",
                season: "2024/2025",
                attendance: 60000
            ),
            Match(
                id: 3,
                homeTeam: "Barcelona",
                awayTeam: "Real Madrid",
                date: "2024-01-17",
                time: "21:00",
                competition: "La Liga",
                venue: "Camp Nou",
                status: .scheduled,
                homeScore: nil,
                awayScore: nil,
                stadium: "Camp Nou",
                city: "Barcelona",
                country: "Spain",
                referee: "Mateu Lahoz",
                season: "2024/2025",
                attendance: 99000
            )
        ]
    }
} 