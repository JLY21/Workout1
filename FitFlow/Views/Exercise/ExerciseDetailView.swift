import SwiftUI

struct ExerciseDetailView: View {
    let exercise: Exercise
    @Environment(\.dismiss) var dismiss
    @State private var currentStep: Int = 0
    @State private var timerActive: Bool = false
    @State private var timeRemaining: Int = 0
    @State private var timer: Timer? = nil

    var body: some View {
        NavigationStack {
            ZStack {
                DS.Color.background.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        heroSection
                        detailsSection
                        instructionsSection
                        if !exercise.tips.isEmpty { tipsSection }
                        musclesSection
                        timerSection
                        Spacer(minLength: 40)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: - Hero

    private var heroSection: some View {
        VStack(spacing: 0) {
            // Nav
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .light))
                        .foregroundColor(DS.Color.textSecondary)
                        .frame(width: 36, height: 36)
                        .background(DS.Color.surface)
                        .clipShape(Circle())
                }
                Spacer()
                CategoryPill(category: exercise.category)
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
            .padding(.bottom, 28)

            // Large illustration area
            ZStack {
                RoundedRectangle(cornerRadius: DS.Radius.large)
                    .fill(exercise.category.dsColor.opacity(0.08))
                    .frame(height: 180)

                VStack(spacing: 16) {
                    Image(systemName: exercise.symbolName)
                        .font(.system(size: 72, weight: .ultraLight))
                        .foregroundColor(exercise.category.dsColor.opacity(0.7))

                    // Animated wave below icon (decorative)
                    HStack(spacing: 3) {
                        ForEach(0..<7) { i in
                            Capsule()
                                .fill(exercise.category.dsColor.opacity(0.2))
                                .frame(width: 3, height: CGFloat([12, 18, 10, 22, 14, 20, 10][i]))
                        }
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 24)

            // Title
            VStack(alignment: .leading, spacing: 8) {
                Text(exercise.name)
                    .font(DS.Font.display(26, weight: .light))
                    .foregroundColor(DS.Color.textPrimary)

                HStack(spacing: 8) {
                    EquipmentTag(equipment: exercise.equipment)
                    Text(exercise.difficulty.rawValue)
                        .font(DS.Font.body(11))
                        .foregroundColor(DS.Color.textTertiary)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(DS.Color.surfaceElevated)
                        .clipShape(Capsule())
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 24)
            .padding(.bottom, 24)

            DividerLine()
        }
    }

    // MARK: - Details Row

    private var detailsSection: some View {
        HStack(spacing: 0) {
            if let duration = exercise.duration {
                DetailStat(
                    value: formatDuration(duration),
                    label: "Duration",
                    icon: "clock"
                )
                detailDivider
            }
            if let sets = exercise.sets {
                DetailStat(value: "\(sets)", label: "Sets", icon: "repeat")
                detailDivider
            }
            if let reps = exercise.reps {
                DetailStat(value: reps, label: "Reps", icon: "arrow.clockwise")
                detailDivider
            }
            DetailStat(
                value: "\(exercise.restSeconds)s",
                label: "Rest",
                icon: "pause.circle"
            )
        }
        .padding(.vertical, 20)
        .background(DS.Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
        .padding(.horizontal, 24)
        .padding(.top, 24)
    }

    private var detailDivider: some View {
        Rectangle()
            .fill(DS.Color.border)
            .frame(width: 1, height: 32)
    }

    // MARK: - Instructions

    private var instructionsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("How to do it")
                .font(DS.Font.body(12, weight: .semibold))
                .foregroundColor(DS.Color.textTertiary)
                .tracking(1)
                .padding(.horizontal, 24)
                .padding(.top, 28)

            VStack(spacing: 12) {
                ForEach(Array(exercise.instructions.enumerated()), id: \.offset) { index, instruction in
                    InstructionStep(number: index + 1, text: instruction, isActive: index == currentStep)
                        .onTapGesture { currentStep = index }
                }
            }
            .padding(.horizontal, 24)

            // Step navigator
            if exercise.instructions.count > 1 {
                HStack(spacing: 8) {
                    Button(action: { if currentStep > 0 { currentStep -= 1 } }) {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(currentStep == 0 ? DS.Color.textTertiary : DS.Color.textPrimary)
                    }
                    .disabled(currentStep == 0)

                    Spacer()

                    HStack(spacing: 6) {
                        ForEach(0..<exercise.instructions.count, id: \.self) { i in
                            Circle()
                                .fill(i == currentStep ? DS.Color.accent : DS.Color.border)
                                .frame(width: 6, height: 6)
                        }
                    }

                    Spacer()

                    Button(action: { if currentStep < exercise.instructions.count - 1 { currentStep += 1 } }) {
                        Image(systemName: "arrow.right")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(currentStep == exercise.instructions.count - 1 ? DS.Color.textTertiary : DS.Color.textPrimary)
                    }
                    .disabled(currentStep == exercise.instructions.count - 1)
                }
                .padding(.horizontal, 40)
                .padding(.top, 8)
            }
        }
    }

    // MARK: - Tips

    private var tipsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Coach's Tips")
                .font(DS.Font.body(12, weight: .semibold))
                .foregroundColor(DS.Color.textTertiary)
                .tracking(1)

            VStack(spacing: 8) {
                ForEach(exercise.tips, id: \.self) { tip in
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "lightbulb")
                            .font(.system(size: 12))
                            .foregroundColor(DS.Color.accentOrange)
                            .padding(.top, 2)
                        Text(tip)
                            .font(DS.Font.body(14))
                            .foregroundColor(DS.Color.textSecondary)
                            .lineSpacing(3)
                    }
                }
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(DS.Color.accentOrange.opacity(0.05))
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radius.medium)
                .stroke(DS.Color.accentOrange.opacity(0.15), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
        .padding(.horizontal, 24)
        .padding(.top, 24)
    }

    // MARK: - Muscles

    private var musclesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Muscles Worked")
                .font(DS.Font.body(12, weight: .semibold))
                .foregroundColor(DS.Color.textTertiary)
                .tracking(1)

            FlowLayout(spacing: 8) {
                ForEach(exercise.musclesWorked, id: \.self) { muscle in
                    Text(muscle)
                        .font(DS.Font.body(12))
                        .foregroundColor(DS.Color.textSecondary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(DS.Color.surfaceElevated)
                        .clipShape(Capsule())
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 24)
        .padding(.top, 24)
    }

    // MARK: - Timer

    private var timerSection: some View {
        Group {
            if let duration = exercise.duration {
                VStack(spacing: 16) {
                    DividerLine()
                        .padding(.top, 28)

                    Text("Exercise Timer")
                        .font(DS.Font.body(12, weight: .semibold))
                        .foregroundColor(DS.Color.textTertiary)
                        .tracking(1)

                    ZStack {
                        ProgressRing(
                            progress: timerActive || timeRemaining > 0
                                ? Double(duration - timeRemaining) / Double(duration)
                                : 0,
                            size: 100,
                            lineWidth: 7,
                            color: DS.Color.accent
                        )

                        Text(timerActive ? "\(timeRemaining)s" : "\(duration)s")
                            .font(DS.Font.display(22))
                            .foregroundColor(DS.Color.textPrimary)
                    }

                    Button(action: { toggleTimer(duration: duration) }) {
                        Text(timerActive ? "Stop" : (timeRemaining > 0 && timeRemaining < duration ? "Resume" : "Start Timer"))
                            .font(DS.Font.body(15, weight: .medium))
                            .foregroundColor(.white)
                            .padding(.horizontal, 32)
                            .padding(.vertical, 14)
                            .background(timerActive ? Color(hex: "B85A5A") : DS.Color.textPrimary)
                            .clipShape(Capsule())
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 16)
            }
        }
    }

    // MARK: - Helpers

    private func formatDuration(_ seconds: Int) -> String {
        let m = seconds / 60
        let s = seconds % 60
        if m > 0 && s > 0 { return "\(m)m \(s)s" }
        if m > 0 { return "\(m) min" }
        return "\(s) sec"
    }

    private func toggleTimer(duration: Int) {
        if timerActive {
            timer?.invalidate()
            timer = nil
            timerActive = false
        } else {
            if timeRemaining == 0 || timeRemaining == duration { timeRemaining = duration }
            timerActive = true
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                Task { @MainActor in
                    if self.timeRemaining > 0 {
                        self.timeRemaining -= 1
                    } else {
                        self.timer?.invalidate()
                        self.timer = nil
                        self.timerActive = false
                    }
                }
            }
        }
    }
}

// MARK: - Instruction Step

struct InstructionStep: View {
    let number: Int
    let text: String
    var isActive: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                Circle()
                    .fill(isActive ? DS.Color.accent : DS.Color.surfaceElevated)
                    .frame(width: 28, height: 28)
                Text("\(number)")
                    .font(DS.Font.body(12, weight: .semibold))
                    .foregroundColor(isActive ? .white : DS.Color.textTertiary)
            }
            Text(text)
                .font(DS.Font.body(14))
                .foregroundColor(isActive ? DS.Color.textPrimary : DS.Color.textSecondary)
                .lineSpacing(4)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(14)
        .background(isActive ? DS.Color.accent.opacity(0.05) : DS.Color.surface)
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radius.small)
                .stroke(isActive ? DS.Color.accent.opacity(0.2) : DS.Color.border.opacity(0.5), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.small))
        .animation(.easeInOut(duration: 0.15), value: isActive)
    }
}

// MARK: - Detail Stat

struct DetailStat: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundColor(DS.Color.textTertiary)
            Text(value)
                .font(DS.Font.display(18))
                .foregroundColor(DS.Color.textPrimary)
            Text(label)
                .font(DS.Font.body(10))
                .foregroundColor(DS.Color.textTertiary)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Flow Layout

struct FlowLayout: Layout {
    var spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        var height: CGFloat = 0
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > width, x > 0 {
                y += rowHeight + spacing
                x = 0
                rowHeight = 0
            }
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }
        height = y + rowHeight
        return CGSize(width: width, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX, x > bounds.minX {
                y += rowHeight + spacing
                x = bounds.minX
                rowHeight = 0
            }
            subview.place(at: CGPoint(x: x, y: y), proposal: .unspecified)
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }
    }
}
