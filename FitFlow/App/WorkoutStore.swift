import Foundation
import SwiftUI

@MainActor
class WorkoutStore: ObservableObject {
    @Published var weeks: [WeekPlan] = []
    @Published var currentWeekIndex: Int = 0
    @Published var progress: UserProgress = UserProgress()
    @Published var activeDay: WorkoutDay? = nil

    private let weeksKey = "fitflow_weeks_v1"
    private let progressKey = "fitflow_progress_v1"

    init() {
        load()
    }

    var currentWeek: WeekPlan {
        get { weeks[currentWeekIndex] }
    }

    func markDayComplete(_ day: WorkoutDay, inWeek weekIndex: Int) {
        guard weekIndex < weeks.count,
              let dayIndex = weeks[weekIndex].days.firstIndex(where: { $0.id == day.id }) else { return }

        weeks[weekIndex].days[dayIndex].isCompleted = true
        weeks[weekIndex].days[dayIndex].completedDate = Date()

        progress.totalWorkoutsCompleted += 1
        updateStreak()
        save()
    }

    func resetDay(_ day: WorkoutDay, inWeek weekIndex: Int) {
        guard weekIndex < weeks.count,
              let dayIndex = weeks[weekIndex].days.firstIndex(where: { $0.id == day.id }) else { return }
        weeks[weekIndex].days[dayIndex].isCompleted = false
        weeks[weekIndex].days[dayIndex].completedDate = nil
        save()
    }

    private func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let last = progress.lastWorkoutDate {
            let lastDay = calendar.startOfDay(for: last)
            let diff = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0
            if diff == 1 {
                progress.currentStreak += 1
            } else if diff > 1 {
                progress.currentStreak = 1
            }
        } else {
            progress.currentStreak = 1
        }

        if progress.currentStreak > progress.longestStreak {
            progress.longestStreak = progress.currentStreak
        }

        progress.lastWorkoutDate = Date()
    }

    func selectWeek(_ index: Int) {
        guard index < weeks.count else { return }
        currentWeekIndex = index
    }

    // MARK: - Persistence

    func save() {
        if let encoded = try? JSONEncoder().encode(weeks) {
            UserDefaults.standard.set(encoded, forKey: weeksKey)
        }
        if let encoded = try? JSONEncoder().encode(progress) {
            UserDefaults.standard.set(encoded, forKey: progressKey)
        }
    }

    func load() {
        if let data = UserDefaults.standard.data(forKey: weeksKey),
           let decoded = try? JSONDecoder().decode([WeekPlan].self, from: data) {
            weeks = decoded
        } else {
            weeks = WeekPlanner.generateAllWeeks()
        }

        if let data = UserDefaults.standard.data(forKey: progressKey),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            progress = decoded
        }
    }

    func resetAll() {
        weeks = WeekPlanner.generateAllWeeks()
        progress = UserProgress()
        currentWeekIndex = 0
        save()
    }
}
