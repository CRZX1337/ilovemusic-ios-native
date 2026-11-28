import SwiftUI

struct PlayerView: View {
    let station: Station
    @Binding var isExpanded: Bool
    var namespace: Namespace.ID

    @Environment(RadioPlayer.self) private var player
    @Environment(FavoritesStore.self) private var favorites
    @Environment(\.accessibilityReduceTransparency) private var systemReduceTransparency
    @Environment(\.glassReduce) private var glassReduce

    private var reduceTransparency: Bool { systemReduceTransparency || glassReduce }
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var dragOffset: CGFloat = 0
    @ScaledMetric(relativeTo: .largeTitle) private var artworkSide: CGFloat = 318

    private var title: String {
        player.nowTitle.isEmpty ? station.shortName : player.nowTitle
    }

    private var subtitle: String {
        player.nowArtist.isEmpty ? station.tagline : player.nowArtist
    }

    var body: some View {
        ZStack {
            AmbientBackground(colors: station.gradient, intensity: 1.5)
            LinearGradient(colors: [.black.opacity(0.18), .black.opacity(0.78)],
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                content
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .offset(y: dragOffset)
        .gesture(dismissGesture)
        .sensoryFeedback(.impact(weight: .light), trigger: player.isPlaying)
        .accessibilityAddTraits(.isModal)
    }

    private var content: some View {
        VStack(spacing: 20) {
            topBar
            artwork
            metadata
            controls
            statusLine
        }
        .padding(.horizontal, 24)
        .padding(.top, 6)
        .padding(.bottom, 32)
    }

    private var topBar: some View {
        HStack {
            GlassIconButton(systemName: "chevron.down", size: 40, accessibilityLabel: "Close player") {
                close()
            }
            Spacer()
            liveBadge
            Spacer()
            Color.clear.frame(width: 40, height: 40)
        }
        .padding(.top, 4)
    }

    private var liveBadge: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(Color(hex: "#FF5A78"))
                .frame(width: 6, height: 6)
                .opacity(player.isPlaying ? 1 : 0.4)
            Text("LIVE")
                .font(.caption2.weight(.bold))
                .tracking(1.4)
                .foregroundStyle(.white.opacity(0.85))
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 6)
        .glassSurface(reduceTransparency: reduceTransparency, interactive: false)
        .accessibilityLabel("Live stream")
    }

    private var artwork: some View {
        Group {
            if let coverURL = player.coverURL {
                AsyncImage(url: coverURL) { phase in
                    if let image = phase.image {
                        image.resizable().scaledToFill()
                    } else {
                        StationArtwork(station: station)
                    }
                }
            } else {
                StationArtwork(station: station)
            }
        }
        .frame(width: artworkSide, height: artworkSide)
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .strokeBorder(.white.opacity(0.16), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.45), radius: 28, y: 16)
        .matchedGeometryEffect(id: "artwork", in: namespace, isSource: isExpanded)
        .padding(.top, 4)
        .gesture(dismissGesture)
        .accessibilityLabel("Artwork for \(station.shortName)")
    }

    private var metadata: some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.title2.weight(.bold))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .contentTransition(.interpolate)
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
            Text(station.name)
                .font(.caption2.weight(.semibold))
                .tracking(1.2)
                .foregroundStyle(.tertiary)
                .padding(.top, 2)
        }
        .frame(maxWidth: .infinity)
    }

    private var controls: some View {
        GlassEffectContainer(spacing: 22) {
            VStack(spacing: 18) {
                HStack(spacing: 22) {
                    GlassIconButton(systemName: "backward.end.fill", size: 54, accessibilityLabel: "Previous station") {
                        player.previous()
                        Haptics.tap()
                    }

                    Button {
                        player.toggle()
                        Haptics.tap()
                    } label: {
                        Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundStyle(.black)
                            .frame(width: 78, height: 78)
                            .contentShape(Circle())
                            .symbolEffect(.bounce, value: player.isPlaying)
                            .contentTransition(.symbolEffect(.replace))
                    }
                    .buttonStyle(.glassProminent)
                    .buttonBorderShape(.circle)
                    .tint(.white)
                    .glassEffectID("transport.play", in: namespace)
                    .accessibilityLabel(player.isPlaying ? "Pause" : "Play")

                    GlassIconButton(systemName: "forward.end.fill", size: 54, accessibilityLabel: "Next station") {
                        player.next()
                        Haptics.tap()
                    }
                }

                VolumeSlider(volume: Binding(get: { player.volume }, set: { player.volume = $0 }))
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .glassSurface(reduceTransparency: reduceTransparency, shape: Capsule())

                HStack(spacing: 16) {
                    Button {
                        player.toggleFavorite()
                        Haptics.selection()
                    } label: {
                        Image(systemName: favorites.contains(station) ? "heart.fill" : "heart")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(favorites.contains(station) ? Color(hex: "#FF5A78") : .white)
                            .frame(width: 46, height: 46)
                            .contentShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .glassSurface(reduceTransparency: reduceTransparency, shape: Circle())
                    .glassEffectID("player.favorite", in: namespace)
                    .accessibilityLabel(favorites.contains(station) ? "Remove from favorites" : "Add to favorites")

                    AirPlayButton()
                        .frame(width: 22, height: 22)
                        .frame(width: 46, height: 46)
                        .glassSurface(reduceTransparency: reduceTransparency, interactive: false, shape: Circle())
                        .accessibilityLabel("AirPlay")

                    Spacer()

                    Text("192 kbps · MP3")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 4)
            }
        }
    }

    @ViewBuilder
    private var statusLine: some View {
        switch player.status {
        case .failed(let message):
            VStack(spacing: 8) {
                Text("Stream unavailable")
                    .font(.footnote.weight(.semibold))
                Text(message)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                Button("Try again") {
                    player.play(station)
                }
                .buttonStyle(.glass)
                .controlSize(.small)
            }
            .padding(.top, 4)
        case .loading:
            HStack(spacing: 8) {
                ProgressView().controlSize(.small)
                Text("Connecting…").font(.caption)
            }
            .foregroundStyle(.secondary)
        default:
            EmptyView()
        }
    }

    private var dismissGesture: some Gesture {
        DragGesture(minimumDistance: 12)
            .onChanged { value in
                if value.translation.height > 0 {
                    dragOffset = value.translation.height
                }
            }
            .onEnded { value in
                if value.translation.height > 110 {
                    close()
                } else {
                    withAnimation(Theme.softSpring) { dragOffset = 0 }
                }
            }
    }

    private func close() {
        Haptics.tap()
        withAnimation(Theme.softSpring) { isExpanded = false }
        dragOffset = 0
    }
}
