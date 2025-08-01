//
//  ContentView.swift
//  FootballMatches
//
//  Created by Divij Wadhawan on 29.07.25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var apiService = APIService()
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                if apiService.isLoading && apiService.matches.isEmpty {
                    LoadingView()
                } else if let errorMessage = apiService.errorMessage {
                    ErrorView(message: errorMessage) {
                        apiService.fetchUpcomingMatches()
                    }
                } else if apiService.matches.isEmpty {
                    EmptyStateView()
                } else {
                    MatchesListView(matches: apiService.matches)
                }
            }
            .navigationTitle("⚽ Football Matches")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        apiService.refreshMatches()
                    }) {
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.blue)
                    }
                }
            }
        }
        .onAppear {
            apiService.fetchUpcomingMatches()
        }
    }
}

// MARK: - Matches List View
struct MatchesListView: View {
    let matches: [Match]
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(matches) { match in
                    NavigationLink(destination: MatchDetailView(match: match)) {
                        MatchCardView(match: match)
                            .padding(.horizontal, 16)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.vertical, 16)
        }
        .refreshable {
            // This will be handled by the parent view
        }
    }
}

// MARK: - Enhanced Loading View
struct LoadingView: View {
    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                Circle()
                    .stroke(Color.blue.opacity(0.3), lineWidth: 4)
                    .frame(width: 60, height: 60)
                
                Circle()
                    .trim(from: 0, to: 0.7)
                    .stroke(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.blue, Color.green]),
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        style: StrokeStyle(lineWidth: 4, lineCap: .round)
                    )
                    .frame(width: 60, height: 60)
                    .rotationEffect(.degrees(360))
                    .animation(.linear(duration: 1).repeatForever(autoreverses: false), value: UUID())
            }
            
            Text("Loading matches...")
                .font(.headline)
                .foregroundColor(.secondary)
        }
    }
}

// MARK: - Enhanced Error View
struct ErrorView: View {
    let message: String
    let retryAction: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            ZStack {
                Circle()
                    .fill(Color.orange.opacity(0.1))
                    .frame(width: 80, height: 80)
                
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.orange)
            }
            
            VStack(spacing: 12) {
                Text("Oops! Something went wrong")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text(message)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Button(action: retryAction) {
                HStack(spacing: 8) {
                    Image(systemName: "arrow.clockwise")
                    Text("Try Again")
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.blue, Color.green]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(12)
            }
        }
        .padding()
    }
}

// MARK: - Enhanced Empty State View
struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 24) {
            ZStack {
                Circle()
                    .fill(Color.gray.opacity(0.1))
                    .frame(width: 80, height: 80)
                
                Image(systemName: "sportscourt.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.gray)
            }
            
            VStack(spacing: 12) {
                Text("No Matches Found")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("There are no upcoming matches at the moment. Check back later!")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
