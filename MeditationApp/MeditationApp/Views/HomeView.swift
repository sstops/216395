import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var appState: AppState
    @State private var quickDurations: [Int] = [180, 300, 600]
    @State private var selectedMeditation: Meditation?
    @State private var startQuickSeconds: Int?

    var body: some View {
        NavigationStack {
            List {
                if !quickDurations.isEmpty {
                    Section("Быстрый старт") {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(quickDurations, id: \.self) { seconds in
                                    Button {
                                        startQuickSeconds = seconds
                                    } label: {
                                        Text(formatDuration(seconds))
                                            .padding(.vertical, 10)
                                            .padding(.horizontal, 14)
                                            .background(Capsule().fill(Color.teal.opacity(0.15)))
                                    }
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }

                Section("Медитации") {
                    ForEach(appState.meditations) { meditation in
                        NavigationLink {
                            PlayerView(meditation: meditation, quickDurationSeconds: nil)
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(meditation.title)
                                        .font(.headline)
                                    Text(meditation.description)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Text(formatDuration(meditation.durationSeconds))
                                    .font(.footnote)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .contextMenu {
                            Button(appState.favoriteIds.contains(meditation.id) ? "Убрать из избранного" : "В избранное") {
                                appState.toggleFavorite(meditation)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Медитация")
            .toolbar {
                NavigationLink {
                    SettingsView()
                } label: {
                    Image(systemName: "gearshape")
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationDestination(isPresented: Binding(
                get: { startQuickSeconds != nil },
                set: { if !$0 { startQuickSeconds = nil } })
            ) {
                PlayerView(meditation: nil, quickDurationSeconds: startQuickSeconds)
            }
        }
        .tint(.teal)
    }

    private func formatDuration(_ seconds: Int) -> String {
        let m = seconds / 60
        return "\(m) мин"
    }
}
