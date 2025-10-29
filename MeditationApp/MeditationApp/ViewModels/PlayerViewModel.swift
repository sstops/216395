import Foundation
import Combine

final class PlayerViewModel: ObservableObject {
    @Published var remainingSeconds: Int = 0
    @Published var isRunning: Bool = false
    @Published var totalSeconds: Int = 0

    private var timer: DispatchSourceTimer?
    private let audio = AudioService.shared
    private let haptics = HapticsService.shared

    func start(durationSeconds: Int) {
        stop()
        totalSeconds = durationSeconds
        remainingSeconds = durationSeconds
        isRunning = true
        audio.playStartBell()
        haptics.lightTap()

        let t = DispatchSource.makeTimerSource(queue: .main)
        t.schedule(deadline: .now() + 1, repeating: 1)
        t.setEventHandler { [weak self] in
            guard let self else { return }
            guard self.isRunning else { return }
            if self.remainingSeconds > 0 {
                self.remainingSeconds -= 1
            }
            if self.remainingSeconds == 0 {
                self.isRunning = false
                self.audio.playEndBell()
                self.haptics.success()
                self.timer?.cancel()
                self.timer = nil
            }
        }
        t.resume()
        timer = t
    }

    func pause() {
        isRunning = false
    }

    func resume() {
        guard remainingSeconds > 0 else { return }
        isRunning = true
    }

    func stop() {
        isRunning = false
        timer?.cancel()
        timer = nil
        remainingSeconds = 0
        totalSeconds = 0
    }

    var progress: Double {
        guard totalSeconds > 0 else { return 0 }
        return 1.0 - Double(remainingSeconds) / Double(totalSeconds)
    }

    var remainingFormatted: String {
        let m = remainingSeconds / 60
        let s = remainingSeconds % 60
        return String(format: "%02d:%02d", m, s)
    }
}
