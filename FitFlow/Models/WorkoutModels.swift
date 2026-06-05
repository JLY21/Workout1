import Foundation
import SwiftUI

// MARK: - Exercise

struct Exercise: Identifiable, Codable {
    let id: UUID
    let name: String
    let category: ExerciseCategory
    let equipment: Equipment
    let duration: Int? // seconds, nil if rep-based
    let sets: Int?
    let reps: String? // e.g. "10-12" or "8"
    let restSeconds: Int
    let instructions: [String]
    let tips: [String]
    let musclesWorked: [String]
    let isLowBackSafe: Bool
    let symbolName: String // SF Symbol for illustration
    let difficulty: Difficulty
    var isBonus: Bool = false

    init(
        id: UUID = UUID(),
        name: String,
        category: ExerciseCategory,
        equipment: Equipment,
        duration: Int? = nil,
        sets: Int? = nil,
        reps: String? = nil,
        restSeconds: Int = 30,
        instructions: [String],
        tips: [String] = [],
        musclesWorked: [String],
        isLowBackSafe: Bool = true,
        symbolName: String,
        difficulty: Difficulty = .beginner,
        isBonus: Bool = false
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.equipment = equipment
        self.duration = duration
        self.sets = sets
        self.reps = reps
        self.restSeconds = restSeconds
        self.instructions = instructions
        self.tips = tips
        self.musclesWorked = musclesWorked
        self.isLowBackSafe = isLowBackSafe
        self.symbolName = symbolName
        self.difficulty = difficulty
        self.isBonus = isBonus
    }
}

enum ExerciseCategory: String, Codable, CaseIterable {
    case warmup = "Warm-Up"
    case core = "Core"
    case strength = "Strength"
    case cardio = "Cardio"
    case stretch = "Stretch & Recovery"
    case balance = "Balance"

    var color: Color {
        switch self {
        case .warmup: return Color("WarmupColor")
        case .core: return Color("CoreColor")
        case .strength: return Color("StrengthColor")
        case .cardio: return Color("CardioColor")
        case .stretch: return Color("StretchColor")
        case .balance: return Color("BalanceColor")
        }
    }

    var accentColor: Color {
        switch self {
        case .warmup: return .orange
        case .core: return Color(hex: "8B7355")
        case .strength: return Color(hex: "5C6B73")
        case .cardio: return Color(hex: "7B9E87")
        case .stretch: return Color(hex: "9B8EA0")
        case .balance: return Color(hex: "B08D72")
        }
    }
}

enum Equipment: String, Codable {
    case none = "No Equipment"
    case mat = "Yoga Mat"
    case resistanceBand = "Resistance Band"
    case dumbbell = "Dumbbells"
    case kettlebell = "Kettlebell"
    case trx = "TRX"
    case machine = "Machine"
    case treadmill = "Treadmill"
    case elliptical = "Elliptical"
    case bike = "Bike"
    case outdoor = "Outdoors"
}

enum Difficulty: String, Codable {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
}

// MARK: - Workout Day

struct WorkoutDay: Identifiable, Codable {
    let id: UUID
    let dayNumber: Int
    let title: String
    let focus: String
    let totalMinutes: Int
    let bonusMinutes: Int
    let exercises: [Exercise]
    let bonusExercises: [Exercise]
    var isCompleted: Bool = false
    var completedDate: Date? = nil

    var dayLabel: String {
        let labels = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
        guard dayNumber >= 1 && dayNumber <= 7 else { return "Day \(dayNumber)" }
        return labels[dayNumber - 1]
    }

    var shortDayLabel: String {
        let labels = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        guard dayNumber >= 1 && dayNumber <= 7 else { return "D\(dayNumber)" }
        return labels[dayNumber - 1]
    }

    init(
        id: UUID = UUID(),
        dayNumber: Int,
        title: String,
        focus: String,
        totalMinutes: Int,
        bonusMinutes: Int,
        exercises: [Exercise],
        bonusExercises: [Exercise] = [],
        isCompleted: Bool = false
    ) {
        self.id = id
        self.dayNumber = dayNumber
        self.title = title
        self.focus = focus
        self.totalMinutes = totalMinutes
        self.bonusMinutes = bonusMinutes
        self.exercises = exercises
        self.bonusExercises = bonusExercises
        self.isCompleted = isCompleted
    }
}

// MARK: - Week Plan

struct WeekPlan: Identifiable, Codable {
    let id: UUID
    let weekNumber: Int
    var days: [WorkoutDay]
    let theme: String
    let weekNote: String

    var completedDays: Int {
        days.filter { $0.isCompleted }.count
    }

    var progressFraction: Double {
        Double(completedDays) / Double(days.count)
    }

    init(id: UUID = UUID(), weekNumber: Int, days: [WorkoutDay], theme: String, weekNote: String) {
        self.id = id
        self.weekNumber = weekNumber
        self.days = days
        self.theme = theme
        self.weekNote = weekNote
    }
}

// MARK: - User Progress

struct UserProgress: Codable {
    var completedWorkouts: [UUID: Date] = [:]
    var totalWorkoutsCompleted: Int = 0
    var currentStreak: Int = 0
    var longestStreak: Int = 0
    var lastWorkoutDate: Date? = nil
}

// MARK: - Color Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
