import SwiftUI

// MARK: - Design Tokens

enum DS {
    // Palette — sophisticated neutrals
    enum Color {
        static let background = SwiftUI.Color(hex: "F7F5F2")       // warm off-white
        static let surface = SwiftUI.Color(hex: "FFFFFF")
        static let surfaceElevated = SwiftUI.Color(hex: "F0EDE8")   // card bg
        static let border = SwiftUI.Color(hex: "E0DAD3")
        static let textPrimary = SwiftUI.Color(hex: "2C2825")       // near-black warm
        static let textSecondary = SwiftUI.Color(hex: "7A706A")     // warm gray
        static let textTertiary = SwiftUI.Color(hex: "A8A09A")      // light gray
        static let accent = SwiftUI.Color(hex: "8B7355")            // warm brown — core
        static let accentGreen = SwiftUI.Color(hex: "6B8F71")       // sage green — strength
        static let accentBlue = SwiftUI.Color(hex: "5C7A8A")        // slate blue — cardio
        static let accentPurple = SwiftUI.Color(hex: "8A7A9B")      // muted lavender — stretch
        static let accentOrange = SwiftUI.Color(hex: "B8825A")      // terracotta — warmup
        static let success = SwiftUI.Color(hex: "6B8F71")           // sage
        static let successLight = SwiftUI.Color(hex: "EBF2EC")
    }

    enum Font {
        static func display(_ size: CGFloat, weight: SwiftUI.Font.Weight = .light) -> SwiftUI.Font {
            .system(size: size, weight: weight, design: .serif)
        }
        static func body(_ size: CGFloat, weight: SwiftUI.Font.Weight = .regular) -> SwiftUI.Font {
            .system(size: size, weight: weight, design: .default)
        }
        static func mono(_ size: CGFloat) -> SwiftUI.Font {
            .system(size: size, weight: .regular, design: .monospaced)
        }
    }

    enum Radius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 14
        static let large: CGFloat = 20
        static let xl: CGFloat = 28
    }

}

// MARK: - Category accent color helper

extension ExerciseCategory {
    var dsColor: Color {
        switch self {
        case .warmup: return DS.Color.accentOrange
        case .core: return DS.Color.accent
        case .strength: return DS.Color.accentGreen
        case .cardio: return DS.Color.accentBlue
        case .stretch: return DS.Color.accentPurple
        case .balance: return DS.Color.accent
        }
    }
}

// MARK: - Reusable Components

struct CategoryPill: View {
    let category: ExerciseCategory
    var body: some View {
        Text(category.rawValue.uppercased())
            .font(DS.Font.body(9, weight: .semibold))
            .tracking(1.2)
            .foregroundColor(category.dsColor)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(category.dsColor.opacity(0.12))
            .clipShape(Capsule())
    }
}

struct EquipmentTag: View {
    let equipment: Equipment
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: equipmentIcon)
                .font(.system(size: 9))
            Text(equipment.rawValue)
                .font(DS.Font.body(10))
        }
        .foregroundColor(DS.Color.textSecondary)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(DS.Color.border.opacity(0.6))
        .clipShape(Capsule())
    }

    var equipmentIcon: String {
        switch equipment {
        case .none: return "person.fill"
        case .mat: return "rectangle.fill"
        case .resistanceBand: return "link"
        case .dumbbell: return "dumbbell"
        case .kettlebell: return "circle.fill"
        case .trx: return "arrow.up.and.down"
        case .machine: return "gearshape"
        case .treadmill: return "figure.run"
        case .elliptical: return "figure.elliptical"
        case .bike: return "figure.outdoor.cycle"
        case .outdoor: return "leaf"
        }
    }
}

struct CompletionBadge: View {
    var small: Bool = false
    var body: some View {
        Image(systemName: "checkmark")
            .font(.system(size: small ? 8 : 11, weight: .semibold))
            .foregroundColor(.white)
            .frame(width: small ? 18 : 24, height: small ? 18 : 24)
            .background(DS.Color.success)
            .clipShape(Circle())
    }
}

struct TimeBadge: View {
    let minutes: Int
    var isBonus: Bool = false
    var body: some View {
        HStack(spacing: 3) {
            Image(systemName: isBonus ? "plus" : "clock")
                .font(.system(size: 9, weight: .medium))
            Text("\(minutes) min")
                .font(DS.Font.body(11, weight: .medium))
        }
        .foregroundColor(isBonus ? DS.Color.accentGreen : DS.Color.textSecondary)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background((isBonus ? DS.Color.accentGreen : DS.Color.textTertiary).opacity(0.12))
        .clipShape(Capsule())
    }
}

struct SectionHeader: View {
    let title: String
    var subtitle: String? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(DS.Font.display(22))
                .foregroundColor(DS.Color.textPrimary)
            if let sub = subtitle {
                Text(sub)
                    .font(DS.Font.body(13))
                    .foregroundColor(DS.Color.textSecondary)
            }
        }
    }
}

struct DividerLine: View {
    var body: some View {
        Rectangle()
            .fill(DS.Color.border)
            .frame(height: 1)
    }
}

// MARK: - Progress Ring

struct ProgressRing: View {
    let progress: Double
    let size: CGFloat
    var lineWidth: CGFloat = 5
    var color: Color = DS.Color.accent

    var body: some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.15), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: CGFloat(min(progress, 1.0)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.6), value: progress)
        }
        .frame(width: size, height: size)
    }
}

// MARK: - Exercise Symbol View

struct ExerciseSymbol: View {
    let symbolName: String
    let category: ExerciseCategory
    var size: CGFloat = 44

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.28)
                .fill(category.dsColor.opacity(0.1))
                .frame(width: size, height: size)
            Image(systemName: symbolName)
                .font(.system(size: size * 0.42, weight: .light))
                .foregroundColor(category.dsColor)
        }
    }
}

// MARK: - Primary Button

struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    var isDestructive: Bool = false

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(DS.Font.body(16, weight: .medium))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(isDestructive ? Color(hex: "B85A5A") : DS.Color.textPrimary)
                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
        }
    }
}

struct SecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(DS.Font.body(15, weight: .medium))
                .foregroundColor(DS.Color.textPrimary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(DS.Color.surface)
                .overlay(
                    RoundedRectangle(cornerRadius: DS.Radius.medium)
                        .stroke(DS.Color.border, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
        }
    }
}
