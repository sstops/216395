import Foundation

final class PersistenceService {
    static let shared = PersistenceService()
    private init() {}

    private let favoritesKey = "favorites.v1"
    private let reminderKey = "reminderTime.v1"
    private let meditationsKey = "meditations.v1"

    func saveFavoriteIds(_ ids: [UUID]) {
        let strings = ids.map { $0.uuidString }
        UserDefaults.standard.set(strings, forKey: favoritesKey)
    }

    func loadFavoriteIds() -> [UUID] {
        guard let strings = UserDefaults.standard.array(forKey: favoritesKey) as? [String] else { return [] }
        return strings.compactMap(UUID.init(uuidString:))
    }

    func saveReminderTime(_ date: Date?) {
        if let date {
            UserDefaults.standard.set(date.timeIntervalSince1970, forKey: reminderKey)
        } else {
            UserDefaults.standard.removeObject(forKey: reminderKey)
        }
    }

    func loadReminderTime() -> Date? {
        let ts = UserDefaults.standard.double(forKey: reminderKey)
        return ts == 0 ? nil : Date(timeIntervalSince1970: ts)
    }

    func saveMeditations(_ meditations: [Meditation]) {
        let data = try? JSONEncoder().encode(meditations)
        UserDefaults.standard.set(data, forKey: meditationsKey)
    }

    func loadMeditations() -> [Meditation] {
        guard let data = UserDefaults.standard.data(forKey: meditationsKey),
              let meds = try? JSONDecoder().decode([Meditation].self, from: data) else {
            return []
        }
        return meds
    }
}
