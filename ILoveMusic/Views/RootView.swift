import SwiftUI

enum AppTab: Hashable {
    case stations
    case favorites
    case search
}

struct RootView: View {
    @Environment(RadioPlayer.self) private var player
    @Environment(FavoritesStore.self) private var favorites
    @Namespace private var playerNamespace
    @State private var tab: AppTab = .stations
    @State private var isExpanded = false

    var body: some View {
        ZStack {
            TabView(selection: $tab) {
                Tab("Stations", systemImage: "dot.radiowaves.left.and.right", value: AppTab.stations) {
                    StationsView()
                }
                Tab("Favorites", systemImage: "heart.fill", value: AppTab.favorites) {
                    FavoritesView()
                }
                Tab("Search", systemImage: "magnifyingglass", value: AppTab.search) {
                    SearchView()
                }
            }
            .tabBarMinimizeBehavior(.onScrollDown)
            .tabViewBottomAccessory {
                if let station = player.current {
                    MiniPlayer(station: station, isExpanded: $isExpanded, namespace: playerNamespace)
                } else {
                    MiniPlayerPlaceholder(
                        onPlay: { player.play(StationLibrary.all[0]) },
                        onBrowse: { tab = .stations }
                    )
                }
            }

            if isExpanded, let station = player.current {
                PlayerView(station: station, isExpanded: $isExpanded, namespace: playerNamespace) {
                    tab = .stations
                }
                .transition(.opacity)
                .zIndex(2)
            }
        }
        .animation(Theme.softSpring, value: isExpanded)
        .environment(\.glassReduce, LaunchOptions.contains("-reduceTransparency"))
        .task {
            await handleLaunchOptions()
        }
        .task(id: player.current?.id) {
            if player.current == nil { isExpanded = false }
        }
    }

    private func handleLaunchOptions() async {
        if let requested = LaunchOptions.value("-startTab") {
            switch requested {
            case "favorites": tab = .favorites
            case "search": tab = .search
            default: tab = .stations
            }
        }
        if LaunchOptions.contains("-seedFavorites") {
            for id in ["ilovechillhop", "ilovehiphop", "ilovethe90s"] {
                if let station = StationLibrary.station(id: id), !favorites.contains(station) {
                    favorites.toggle(station)
                }
            }
        }
        if LaunchOptions.contains("-demoPlayer"), let station = StationLibrary.all.first {
            player.play(station)
            if let delay = LaunchOptions.value("-pauseAfter"), let seconds = Double(delay) {
                try? await Task.sleep(for: .seconds(seconds))
                player.pause()
            }
            if LaunchOptions.value("-openPlayer") == "1" {
                try? await Task.sleep(for: .milliseconds(1400))
                withAnimation(Theme.softSpring) { isExpanded = true }
            }
        }
    }
}

#Preview("Root") {
    RootView()
        .environment(RadioPlayer())
        .environment(FavoritesStore())
        .preferredColorScheme(.dark)
}
