import SwiftUI
import Observation

@main
struct ILoveMusicApp: App {
    @State private var player = RadioPlayer()
    @State private var favorites = FavoritesStore()

    init() {
        AudioSessionController.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(player)
                .environment(favorites)
                .tint(.white)
                .preferredColorScheme(.dark)
                .task {
                    player.favorites = favorites
                }
        }
    }
}
