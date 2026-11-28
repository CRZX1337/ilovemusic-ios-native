import SwiftUI

struct FavoritesView: View {
    @Environment(FavoritesStore.self) private var favorites
    @Environment(RadioPlayer.self) private var player

    var body: some View {
        NavigationStack {
            Group {
                if favorites.isEmpty {
                    emptyState
                } else {
                    ScrollView {
                        StationGrid(stations: favorites.stations)
                            .padding(.horizontal, 20)
                            .padding(.bottom, 118)
                    }
                }
            }
            .background(AmbientBackground(colors: [Color(hex: "#FF5A78")], intensity: 0.5))
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.large)
            .tabBarMinimizeBehavior(.onScrollDown)
            .toolbar {
                if player.current != nil {
                    ToolbarItem(placement: .topBarTrailing) {
                        AirPlayButton()
                            .frame(width: 28, height: 28)
                            .accessibilityLabel("AirPlay")
                    }
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 18) {
            Image(systemName: "heart")
                .font(.system(size: 44, weight: .light))
                .foregroundStyle(.secondary)
            VStack(spacing: 6) {
                Text("No favorites yet")
                    .font(.title3.weight(.semibold))
                Text("Tap the heart on a station to keep it one tap away.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(32)
    }
}
