import SwiftUI

struct PlayerView: View {
    let meditation: Meditation?
    let quickDurationSeconds: Int?

    @StateObject private var viewModel = PlayerViewModel()

    private var duration: Int {
        if let quickDurationSeconds { return quickDurationSeconds }
        return meditation?.durationSeconds ?? 300
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            BreathingView()
                .accessibilityLabel("Анимация дыхания")

            VStack(spacing: 8) {
                Text(viewModel.remainingFormatted)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .monospacedDigit()

                ProgressView(value: viewModel.progress)
                    .tint(.teal)
                    .padding(.horizontal, 24)
            }

            HStack(spacing: 16) {
                if !viewModel.isRunning && viewModel.remainingSeconds == 0 {
                    Button {
                        viewModel.start(durationSeconds: duration)
                    } label: {
                        controlLabel("Старт", systemImage: "play.fill")
                    }
                } else if viewModel.isRunning {
                    Button {
                        viewModel.pause()
                    } label: {
                        controlLabel("Пауза", systemImage: "pause.fill")
                    }

                    Button(role: .destructive) {
                        viewModel.stop()
                    } label: {
                        controlLabel("Стоп", systemImage: "stop.fill")
                    }
                } else if viewModel.remainingSeconds > 0 {
                    Button {
                        viewModel.resume()
                    } label: {
                        controlLabel("Продолжить", systemImage: "play.circle.fill")
                    }

                    Button(role: .destructive) {
                        viewModel.stop()
                    } label: {
                        controlLabel("Сброс", systemImage: "xmark.circle.fill")
                    }
                }
            }
            .padding(.top, 8)

            Spacer()
        }
        .padding()
        .navigationTitle(meditation?.title ?? "Быстрая сессия")
        .onAppear {
            if viewModel.remainingSeconds == 0 && quickDurationSeconds != nil {
                viewModel.start(durationSeconds: duration)
            }
        }
    }

    private func controlLabel(_ title: String, systemImage: String) -> some View {
        Label {
            Text(title).font(.headline)
        } icon: {
            Image(systemName: systemImage)
                .font(.title2)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .background(RoundedRectangle(cornerRadius: 12).fill(Color.teal.opacity(0.15)))
    }
}
