import Foundation
import Observation

@MainActor
@Observable
final class FavoritesStore {
    private(set) var ids: Set<String> = []

    private let key = "favorites.v1"
    private let defaults = UserDefaults.standard

    init() {
        if let stored = defaults.array(forKey: key) as? [String] {
            ids = Set(stored)
        }
    }

    func contains(_ station: Station) -> Bool {
        ids.contains(station.id)
    }

    func toggle(_ station: Station) {
        if ids.contains(station.id) {
            ids.remove(station.id)
        } else {
            ids.insert(station.id)
        }
        defaults.set(Array(ids), forKey: key)
    }

    var stations: [Station] {
        StationLibrary.all.filter { ids.contains($0.id) }
    }

    var isEmpty: Bool { ids.isEmpty }
}
