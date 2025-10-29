import AVFoundation
import AudioToolbox

final class AudioService {
    static let shared = AudioService()
    private let session = AVAudioSession.sharedInstance()

    private init() {
        try? session.setCategory(.ambient, options: [.mixWithOthers])
        try? session.setActive(true, options: [])
    }

    func playStartBell() {
        AudioServicesPlaySystemSound(1057) // begin recording
    }

    func playEndBell() {
        AudioServicesPlaySystemSound(1054) // end recording
    }
}
