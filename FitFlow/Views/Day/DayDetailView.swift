import SwiftUI

struct DayDetailView: View {
    let day: WorkoutDay
    let weekIndex: Int

    @EnvironmentObject var store: WorkoutStore
    @Environment(\.dismiss) var dismiss
    @State private var selectedExercise: Exercise? = nil
    @State private var showBonusSection: Bool = false
    @State private var showCompleteConfirm: Bool = false

    var isCompleted: Bool { store.weeks[weekIndex].days.first(where: { $0.id == day.id })?.isCompleted ?? false }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                DS.Color.background.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        dayHeader
                        mainExercises
                        if !day.bonusExercises.isEmpty {
                            bonusSection
                        }
                        Spacer(minLength: 100)
                    }
                }

                bottomBar
            }
            .navigationBarHidden(true)
            .sheet(item: $selectedExercise) { exercise in
                ExerciseDetailView(exercise: exercise)
            }
            .confirmationDialog(
                isCompleted ? "Mark as incomplete?" : "Mark this workout as complete?",
                isPresented: $showCompleteConfirm,
                titleVisibility: .visible
            ) {
                Button(isCompleted ? "Mark Incomplete" : "Complete Workout", role: isCompleted ? .destructive : .none) {
                    if isCompleted {
                        store.resetDay(day, inWeek: weekIndex)
                    } else {
                        store.markDayComplete(day, inWeek: weekIndex)
                    }
                    dismiss()
                }
                Button("Cancel", role: .cancel) {}
            }
        }
    }

    // MARK: - Header

    private var dayHeader: some View {
        VStack(spacing: 0) {
            // Nav bar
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
                if isCompleted {
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(DS.Color.success)
                            .font(.system(size: 14))
                        Text("Completed")
                            .font(DS.Font.body(13, weight: .medium))
                            .foregroundColor(DS.Color.success)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(DS.Color.successLight)
                    .clipShape(Capsule())
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
            .padding(.bottom, 24)

            // Title block
            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(day.dayLabel.uppercased())
                            .font(DS.Font.body(11, weight: .semibold))
                            .foregroundColor(DS.Color.textTertiary)
                            .tracking(1.5)
                        Text(day.title)
                            .font(DS.Font.display(28, weight: .light))
                            .foregroundColor(DS.Color.textPrimary)
                        Text(day.focus)
                            .font(DS.Font.body(14))
                            .foregroundColor(DS.Color.textSecondary)
                    }
                    Spacer()
                }

                HStack(spacing: 10) {
                    TimeBadge(minutes: day.totalMinutes)
                    if day.bonusMinutes > 0 {
                        TimeBadge(minutes: day.bonusMinutes, isBonus: true)
                    }
                    Spacer()
                    Text("\(day.exercises.count) movements")
                        .font(DS.Font.body(12))
                        .foregroundColor(DS.Color.textTertiary)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 28)

            DividerLine()
        }
    }

    // MARK: - Main Exercises

    private var mainExercises: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("Workout")
                    .font(DS.Font.body(12, weight: .semibold))
                    .foregroundColor(DS.Color.textTertiary)
                    .tracking(1)
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 12)
                Spacer()
            }

            VStack(spacing: 1) {
                ForEach(Array(day.exercises.enumerated()), id: \.element.id) { index, exercise in
                    ExerciseRowView(exercise: exercise, number: index + 1)
                        .onTapGesture { selectedExercise = exercise }
                }
            }
            .background(DS.Color.surface)
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
            .padding(.horizontal, 24)
        }
    }

    // MARK: - Bonus Section

    private var bonusSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button(action: { withAnimation(.easeInOut(duration: 0.2)) { showBonusSection.toggle() } }) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 6) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 13))
                                .foregroundColor(DS.Color.accentGreen)
                            Text("Feeling Ambitious?")
                                .font(DS.Font.body(13, weight: .semibold))
                                .foregroundColor(DS.Color.textPrimary)
                        }
                        Text("+\(day.bonusMinutes) min bonus · \(day.bonusExercises.count) more exercises")
                            .font(DS.Font.body(12))
                            .foregroundColor(DS.Color.textSecondary)
                    }
                    Spacer()
                    Image(systemName: showBonusSection ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(DS.Color.textTertiary)
                }
                .padding(18)
                .background(DS.Color.accentGreen.opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: DS.Radius.medium)
                        .stroke(DS.Color.accentGreen.opacity(0.2), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 24)
            .padding(.top, 16)

            if showBonusSection {
                VStack(spacing: 1) {
                    ForEach(Array(day.bonusExercises.enumerated()), id: \.element.id) { index, exercise in
                        ExerciseRowView(exercise: exercise, number: index + 1, isBonus: true)
                            .onTapGesture { selectedExercise = exercise }
                    }
                }
                .background(DS.Color.surface)
                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
                .padding(.horizontal, 24)
                .padding(.top, 8)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    // MARK: - Bottom Bar

    private var bottomBar: some View {
        VStack(spacing: 12) {
            DividerLine()
            HStack(spacing: 12) {
                PrimaryButton(
                    title: isCompleted ? "Mark Incomplete" : "Mark Complete",
                    action: { showCompleteConfirm = true },
                    isDestructive: isCompleted
                )
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 34)
        }
        .background(DS.Color.background)
    }
}

// MARK: - Exercise Row

struct ExerciseRowView: View {
    let exercise: Exercise
    let number: Int
    var isBonus: Bool = false

    var body: some View {
        HStack(spacing: 14) {
            // Number
            Text("\(number)")
                .font(DS.Font.mono(12))
                .foregroundColor(DS.Color.textTertiary)
                .frame(width: 20, alignment: .center)

            ExerciseSymbol(symbolName: exercise.symbolName, category: exercise.category, size: 40)

            VStack(alignment: .leading, spacing: 4) {
                Text(exercise.name)
                    .font(DS.Font.body(15, weight: .medium))
                    .foregroundColor(DS.Color.textPrimary)

                HStack(spacing: 6) {
                    CategoryPill(category: exercise.category)
                    Text(exerciseSummary)
                        .font(DS.Font.body(11))
                        .foregroundColor(DS.Color.textSecondary)
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 11, weight: .light))
                .foregroundColor(DS.Color.textTertiary)
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 16)
        .background(isBonus ? DS.Color.accentGreen.opacity(0.03) : DS.Color.surface)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(DS.Color.border.opacity(0.5))
                .frame(height: 0.5)
                .padding(.leading, 16)
        }
    }

    private var exerciseSummary: String {
        if let duration = exercise.duration {
            let mins = duration / 60
            let secs = duration % 60
            if mins > 0 { return "\(mins) min \(secs > 0 ? "\(secs)s" : "")" }
            return "\(secs) sec"
        }
        if let sets = exercise.sets, let reps = exercise.reps {
            return "\(sets) × \(reps)"
        }
        return ""
    }
}
