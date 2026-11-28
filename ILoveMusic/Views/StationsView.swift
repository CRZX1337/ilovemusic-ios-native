import SwiftUI

struct StationsView: View {
    @Environment(RadioPlayer.self) private var player

    private var hero: [Station] {
        ["iloveradio", "ilove2dance", "ilovechillhop"].compactMap { StationLibrary.station(id: $0) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 26, pinnedViews: [.sectionHeaders]) {
                    header
                    featured
                    ForEach(StationLibrary.categories, id: \.self) { category in
                        Section {
                            StationGrid(stations: StationLibrary.all.filter { $0.category == category })
                        } header: {
                            SectionHeader(title: category)
                        }
                    }
                    footer
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 118)
            }
            .background(AmbientBackground(colors: hero.first.map { $0.gradient } ?? [], intensity: 0.55))
            .navigationTitle("Stations")
            .navigationBarTitleDisplayMode(.large)
            .tabBarMinimizeBehavior(.onScrollDown)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    AirPlayButton()
                        .frame(width: 28, height: 28)
                        .accessibilityLabel("AirPlay")
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("I LOVE MUSIC")
                .font(.caption.weight(.semibold))
                .tracking(2.4)
                .foregroundStyle(.secondary)
            Text("Everything live, right now.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            HStack(spacing: 8) {
                EqualizerBars(isActive: player.isPlaying, maxHeight: 12)
                Text("\(StationLibrary.all.count) channels on air")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 4)
    }

    private var featured: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 14) {
                ForEach(hero) { station in
                    Button {
                        player.play(station)
                        Haptics.tap()
                    } label: {
                        StationArtwork(station: station)
                            .frame(width: 300, height: 168)
                            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                            .overlay(alignment: .bottomLeading) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("FEATURED")
                                        .font(.caption2.weight(.bold))
                                        .tracking(1.6)
                                        .foregroundStyle(.white.opacity(0.7))
                                    Text(station.shortName)
                                        .font(.title3.weight(.bold))
                                        .foregroundStyle(.white)
                                        .lineLimit(2)
                                        .minimumScaleFactor(0.75)
                                }
                                .padding(16)
                            }
                            .overlay {
                                RoundedRectangle(cornerRadius: 24, style: .continuous)
                                    .strokeBorder(.white.opacity(0.14), lineWidth: 1)
                            }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 2)
        }
        .scrollClipDisabled()
    }

    private var footer: some View {
        Text("Streams are provided by ilovemusic.de. Live radio, no on-demand.")
            .font(.footnote)
            .foregroundStyle(.tertiary)
            .padding(.top, 8)
    }
}

struct SectionHeader: View {
    let title: String

    var body: some View {
        Text(title.uppercased())
            .font(.footnote.weight(.semibold))
            .tracking(1.2)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 8)
            .background(.ultraThinMaterial.opacity(0.001))
    }
}
