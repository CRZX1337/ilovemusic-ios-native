import SwiftUI

struct SearchView: View {
    @State private var query = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                if query.isEmpty {
                    browse
                } else if results.isEmpty {
                    Text("Nothing matches “\(query)”.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)
                        .padding(.top, 12)
                } else {
                    StationGrid(stations: results)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 118)
                }
            }
            .background(AmbientBackground(colors: [Color(hex: "#8C7BFF")], intensity: 0.45))
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.large)
            .tabBarMinimizeBehavior(.onScrollDown)
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "Stations and moods")
        }
    }

    private var results: [Station] {
        StationLibrary.search(query)
    }

    private var browse: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Browse by mood")
                .font(.headline)
                .padding(.horizontal, 20)
            FlowGrid(items: StationLibrary.categories) { query = $0 }
                .padding(.horizontal, 20)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 8)
    }
}

private struct FlowGrid: View {
    let items: [String]
    var onSelect: (String) -> Void
    private let columns = [GridItem(.adaptive(minimum: 104), spacing: 10)]

    var body: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: 10) {
            ForEach(items, id: \.self) { item in
                Button {
                    onSelect(item)
                    Haptics.selection()
                } label: {
                    Text(item)
                        .font(.subheadline.weight(.medium))
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 12)
                        .background(.white.opacity(0.07), in: Capsule())
                        .overlay(Capsule().strokeBorder(.white.opacity(0.10), lineWidth: 1))
                }
                .buttonStyle(.plain)
            }
        }
    }
}
