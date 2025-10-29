import Foundation

struct Meditation: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var durationSeconds: Int
    var description: String
    var category: String
    var isFavorite: Bool

    init(id: UUID = UUID(), title: String, durationSeconds: Int, description: String, category: String, isFavorite: Bool = false) {
        self.id = id
        self.title = title
        self.durationSeconds = durationSeconds
        self.description = description
        self.category = category
        self.isFavorite = isFavorite
    }
}

extension Meditation {
    static let samples: [Meditation] = [
        Meditation(title: "Быстрая пауза", durationSeconds: 180, description: "Короткая перезагрузка на 3 минуты.", category: "Быстрые"),
        Meditation(title: "Спокойное дыхание", durationSeconds: 300, description: "Дыхательная практика 4–4.", category: "Дыхание"),
        Meditation(title: "Осознанность", durationSeconds: 600, description: "Наблюдение за ощущениями и мыслями.", category: "Осознанность")
    ]
}
