import SwiftUI

struct MatchDetailView: View {
    let match: Match
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header with competition info and flag
                VStack(spacing: 12) {
                    HStack(spacing: 12) {
                        Image(systemName: "trophy.fill")
                            .font(.system(size: 30))
                            .foregroundColor(CompetitionColors.getColor(for: match.competition))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(match.competition)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            HStack(spacing: 8) {
                                Text(CountryFlags.getFlag(for: getCountryCode()))
                                    .font(.title2)
                                Text(match.country)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        
                        Spacer()
                    }
                }
                .padding(.top, 20)
                .padding(.horizontal, 20)
                
                // Match status with enhanced design
                HStack {
                    StatusBadge(status: match.status)
                        .scaleEffect(1.2)
                    
                    Spacer()
                    
                    // Season info
                    VStack(spacing: 4) {
                        Text("Season")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(match.season)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
                .padding(.horizontal, 20)
                
                // Teams section with enhanced design
                VStack(spacing: 24) {
                    // Home team
                    TeamDetailView(teamName: match.homeTeam, isHome: true)
                    
                    // VS section with enhanced styling
                    VStack(spacing: 12) {
                        HStack(spacing: 16) {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 2)
                            
                            Text("VS")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 8)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color(.systemGray6))
                                )
                            
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 2)
                        }
                        
                        VStack(spacing: 6) {
                            Text(match.formattedTime)
                                .font(.title3)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(
                                    LinearGradient(
                                        gradient: Gradient(colors: [Color.orange, Color.red]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(12)
                            
                            Text(formatDate(match.date))
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 20)
                    
                    // Away team
                    TeamDetailView(teamName: match.awayTeam, isHome: false)
                }
                .padding(.horizontal, 20)
                
                // Venue section with enhanced design
                VStack(spacing: 12) {
                    HStack {
                        Image(systemName: "location.fill")
                            .foregroundColor(.green)
                        Text("Venue")
                            .font(.headline)
                            .fontWeight(.semibold)
                        Spacer()
                    }
                    
                    Text(match.fullVenue)
                        .font(.body)
                        .foregroundColor(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 8)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray6))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.green.opacity(0.3), lineWidth: 1)
                        )
                )
                .padding(.horizontal, 20)
                
                // Match info with enhanced design
                VStack(spacing: 12) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.blue)
                        Text("Match Information")
                            .font(.headline)
                            .fontWeight(.semibold)
                        Spacer()
                    }
                    
                    VStack(spacing: 8) {
                        InfoRow(title: "Date", value: formatDate(match.date), icon: "calendar")
                        InfoRow(title: "Time", value: match.formattedTime, icon: "clock")
                        InfoRow(title: "Status", value: match.status.displayName, icon: "circle.fill")
                        InfoRow(title: "Competition", value: match.competition, icon: "trophy")
                        InfoRow(title: "Referee", value: match.referee, icon: "person")
                        InfoRow(title: "Season", value: match.season, icon: "calendar.badge.clock")
                        if let attendance = match.attendance {
                            InfoRow(title: "Attendance", value: "\(attendance)", icon: "person.3")
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray6))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.blue.opacity(0.3), lineWidth: 1)
                        )
                )
                .padding(.horizontal, 20)
                
                // Score section (if available) with enhanced design
                if let homeScore = match.homeScore, let awayScore = match.awayScore {
                    VStack(spacing: 16) {
                        HStack {
                            Image(systemName: "sportscourt.fill")
                                .foregroundColor(.purple)
                            Text("Final Score")
                                .font(.headline)
                                .fontWeight(.semibold)
                            Spacer()
                        }
                        
                        HStack(spacing: 20) {
                            VStack(spacing: 8) {
                                Text(match.homeTeam)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .multilineTextAlignment(.center)
                                    .lineLimit(2)
                                
                                Text("\(homeScore)")
                                    .font(.system(size: 48, weight: .bold, design: .rounded))
                                    .foregroundColor(.primary)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 12)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(
                                                LinearGradient(
                                                    gradient: Gradient(colors: [
                                                        TeamColors.shared.getTeamColors(for: match.homeTeam).primary,
                                                        TeamColors.shared.getTeamColors(for: match.homeTeam).primary.opacity(0.8)
                                                    ]),
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                    )
                                    .foregroundColor(.white)
                            }
                            .frame(maxWidth: .infinity)
                            
                            Text("-")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.secondary)
                            
                            VStack(spacing: 8) {
                                Text(match.awayTeam)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .multilineTextAlignment(.center)
                                    .lineLimit(2)
                                
                                Text("\(awayScore)")
                                    .font(.system(size: 48, weight: .bold, design: .rounded))
                                    .foregroundColor(.primary)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 12)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(
                                                LinearGradient(
                                                    gradient: Gradient(colors: [
                                                        TeamColors.shared.getTeamColors(for: match.awayTeam).primary,
                                                        TeamColors.shared.getTeamColors(for: match.awayTeam).primary.opacity(0.8)
                                                    ]),
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                    )
                                    .foregroundColor(.white)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.purple.opacity(0.3), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)
                }
            }
            .padding(.bottom, 30)
        }
        .navigationTitle("Match Details")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
    }
    
    private func formatDate(_ dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        guard let date = formatter.date(from: dateString) else {
            return dateString
        }
        
        formatter.dateFormat = "EEEE, MMMM d, yyyy"
        return formatter.string(from: date)
    }
    
    private func getCountryCode() -> String {
        let teamInfo = TeamColors.shared.getTeamInfo(for: match.homeTeam)
        return teamInfo.countryCode
    }
}

// MARK: - Enhanced Team Detail View with Colors
struct TeamDetailView: View {
    let teamName: String
    let isHome: Bool
    
    var body: some View {
        let teamColors = TeamColors.shared.getTeamColors(for: teamName)
        let teamInfo = TeamColors.shared.getTeamInfo(for: teamName)
        
        VStack(spacing: 16) {
            // Team logo with enhanced design
            ZStack {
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
                    .frame(width: 100, height: 100)
                    .shadow(color: teamColors.primary.opacity(0.4), radius: 8, x: 0, y: 4)
                
                Text(String(teamName.prefix(2)))
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 2, x: 0, y: 1)
                
                // Country flag overlay
                VStack {
                    HStack {
                        Spacer()
                        Text(CountryFlags.getFlag(for: teamInfo.countryCode))
                            .font(.title2)
                            .background(Circle().fill(Color.white).frame(width: 24, height: 24))
                            .offset(x: 12, y: -12)
                    }
                    Spacer()
                }
            }
            
            // Team name
            Text(teamName)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .lineLimit(2)
            
            // Home/Away indicator with enhanced design
            HStack(spacing: 6) {
                Image(systemName: isHome ? "house.fill" : "airplane")
                    .font(.caption)
                Text(isHome ? "Home" : "Away")
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .foregroundColor(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 6)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        isHome ? Color.green : Color.blue,
                        isHome ? Color.green.opacity(0.8) : Color.blue.opacity(0.8)
                    ]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(12)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Enhanced Info Row with Icons
struct InfoRow: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 16)
            
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(width: 100, alignment: .leading)
            
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Spacer()
        }
    }
}

#Preview {
    NavigationView {
        MatchDetailView(match: APIService.mockData()[0])
    }
} 