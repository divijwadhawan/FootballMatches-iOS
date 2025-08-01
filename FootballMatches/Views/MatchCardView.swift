import SwiftUI

struct MatchCardView: View {
    let match: Match
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with competition info and country flag
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(match.competition)
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                        
                        Text(CountryFlags.getFlag(for: getCountryCode()))
                            .font(.title2)
                    }
                    
                    Text(match.country)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
                
                Spacer()
                
                // Status badge
                StatusBadge(status: match.status)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        CompetitionColors.getColor(for: match.competition),
                        CompetitionColors.getColor(for: match.competition).opacity(0.8)
                    ]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            
            // Match details
            VStack(spacing: 16) {
                // Teams
                HStack(spacing: 20) {
                    // Home team
                    VStack(spacing: 8) {
                        TeamLogoView(teamName: match.homeTeam, isHome: true)
                        Text(match.homeTeam)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                            .foregroundColor(.primary)
                    }
                    .frame(maxWidth: .infinity)
                    
                    // VS with time
                    VStack(spacing: 6) {
                        Text("VS")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.secondary)
                        
                        Text(match.formattedTime)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.orange)
                            .cornerRadius(8)
                    }
                    
                    // Away team
                    VStack(spacing: 8) {
                        TeamLogoView(teamName: match.awayTeam, isHome: false)
                        Text(match.awayTeam)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                            .foregroundColor(.primary)
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.horizontal, 16)
                
                // Date and venue with enhanced styling
                VStack(spacing: 6) {
                    HStack {
                        Image(systemName: "calendar")
                            .foregroundColor(.blue)
                            .font(.caption)
                        Text(formatDate(match.date))
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.primary)
                    }
                    
                    HStack {
                        Image(systemName: "location")
                            .foregroundColor(.green)
                            .font(.caption)
                        Text(match.fullVenue)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                }
                .padding(.bottom, 16)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            CompetitionColors.getColor(for: match.competition).opacity(0.3),
                            CompetitionColors.getColor(for: match.competition).opacity(0.1)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
    }
    
    private func formatDate(_ dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        guard let date = formatter.date(from: dateString) else {
            return dateString
        }
        
        formatter.dateFormat = "EEEE, MMM d"
        return formatter.string(from: date)
    }
    
    private func getCountryCode() -> String {
        let teamInfo = TeamColors.shared.getTeamInfo(for: match.homeTeam)
        return teamInfo.countryCode
    }
}

// MARK: - Enhanced Team Logo View with Colors
struct TeamLogoView: View {
    let teamName: String
    let isHome: Bool
    
    var body: some View {
        let teamColors = TeamColors.shared.getTeamColors(for: teamName)
        let teamInfo = TeamColors.shared.getTeamInfo(for: teamName)
        
        ZStack {
            // Background circle with team colors
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            teamColors.primary,
                            teamColors.secondary
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 60, height: 60)
                .shadow(color: teamColors.primary.opacity(0.3), radius: 4, x: 0, y: 2)
            
            // Team initials
            Text(String(teamName.prefix(2)))
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.3), radius: 1, x: 0, y: 1)
            
            // Country flag overlay
            VStack {
                HStack {
                    Spacer()
                    Text(CountryFlags.getFlag(for: teamInfo.countryCode))
                        .font(.caption)
                        .background(Circle().fill(Color.white).frame(width: 16, height: 16))
                        .offset(x: 8, y: -8)
                }
                Spacer()
            }
        }
    }
}

// MARK: - Enhanced Status Badge
struct StatusBadge: View {
    let status: MatchStatus
    
    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(Color(status.color))
                .frame(width: 6, height: 6)
            
            Text(status.displayName)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(status.color),
                            Color(status.color).opacity(0.8)
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(12)
        }
    }
}

#Preview {
    MatchCardView(match: APIService.mockData()[0])
        .padding()
} 