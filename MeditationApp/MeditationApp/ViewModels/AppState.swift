import Foundation
import Combine

final class AppState: ObservableObject {
    @Published var meditations: [Meditation]
    @Published var favoriteIds: Set<UUID>
    @Published var dailyReminderTime: Date?

    private let persistence = PersistenceService.shared
    private let notifications = NotificationsService.shared

    init() {
        let savedMeditations = persistence.loadMeditations()
        self.meditations = savedMeditations.isEmpty ? Meditation.samples : savedMeditations
        self.favoriteIds = Set(persistence.loadFavoriteIds())
        self.dailyReminderTime = persistence.loadReminderTime()
    }

    func toggleFavorite(_ meditation: Meditation) {
        if favoriteIds.contains(meditation.id) {
            favoriteIds.remove(meditation.id)
        } else {
            favoriteIds.insert(meditation.id)
        }
        persistence.saveFavoriteIds(Array(favoriteIds))
    }

    func setDailyReminder(time: Date?) {
        dailyReminderTime = time
        persistence.saveReminderTime(time)
        if let time {
            notifications.requestAuthorizationIfNeeded { granted in
                guard granted else { return }
                self.notifications.scheduleDailyReminder(at: time)
            }
        } else {
            notifications.cancelDailyReminder()
        }
    }
}
