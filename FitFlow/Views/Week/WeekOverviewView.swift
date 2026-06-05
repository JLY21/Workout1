import SwiftUI

struct WeekOverviewView: View {
    @EnvironmentObject var store: WorkoutStore
    @State private var selectedDay: WorkoutDay? = nil
    @State private var showDaySheet: Bool = false

    var week: WeekPlan { store.currentWeek }

    var body: some View {
        NavigationStack {
            ZStack {
                DS.Color.background.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        headerSection
                        weekSelectorBar
                        statsRow
                        weekNoteCard
                        daysList
                        Spacer(minLength: 40)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showDaySheet) {
                if let day = selectedDay,
                   let weekIndex = store.weeks.firstIndex(where: { $0.id == week.id }) {
                    DayDetailView(day: day, weekIndex: weekIndex)
                        .environmentObject(store)
                }
            }
        }
    }

    // MARK: - Header

    private var headerSection: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("FitFlow")
                    .font(DS.Font.display(32, weight: .light))
                    .foregroundColor(DS.Color.textPrimary)
                Text(weekSubtitle)
                    .font(DS.Font.body(14))
                    .foregroundColor(DS.Color.textSecondary)
            }
            Spacer()
            ProgressRing(
                progress: week.progressFraction,
                size: 52,
                lineWidth: 5,
                color: DS.Color.accent
            )
            .overlay(
                Text("\(week.completedDays)/\(week.days.count)")
                    .font(DS.Font.mono(11))
                    .foregroundColor(DS.Color.textSecondary)
            )
        }
        .padding(.horizontal, 24)
        .padding(.top, 60)
        .padding(.bottom, 20)
    }

    private var weekSubtitle: String {
        let daysLeft = week.days.count - week.completedDays
        if daysLeft == 0 { return "Week complete — well done." }
        if daysLeft == week.days.count { return "Let's get moving." }
        return "\(daysLeft) workout\(daysLeft == 1 ? "" : "s") remaining"
    }

    // MARK: - Week Selector

    private var weekSelectorBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(Array(store.weeks.enumerated()), id: \.element.id) { index, w in
                    WeekChip(
                        weekNumber: w.weekNumber,
                        theme: w.theme,
                        isSelected: index == store.currentWeekIndex,
                        completedFraction: w.progressFraction
                    )
                    .onTapGesture { store.selectWeek(index) }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 4)
        }
    }

    // MARK: - Stats Row

    private var statsRow: some View {
        HStack(spacing: 12) {
            StatPill(
                value: "\(store.progress.currentStreak)",
                label: "day streak",
                icon: "flame.fill",
                color: DS.Color.accentOrange
            )
            StatPill(
                value: "\(store.progress.totalWorkoutsCompleted)",
                label: "total workouts",
                icon: "checkmark.circle.fill",
                color: DS.Color.success
            )
            StatPill(
                value: "\(store.progress.longestStreak)",
                label: "best streak",
                icon: "star.fill",
                color: DS.Color.accent
            )
        }
        .padding(.horizontal, 24)
        .padding(.top, 20)
        .padding(.bottom, 16)
    }

    // MARK: - Week Note

    private var weekNoteCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "text.quote")
                    .font(.system(size: 12))
                    .foregroundColor(DS.Color.accent)
                Text("Week \(week.weekNumber) · \(week.theme)")
                    .font(DS.Font.body(11, weight: .semibold))
                    .foregroundColor(DS.Color.accent)
                    .tracking(0.5)
            }
            Text(week.weekNote)
                .font(DS.Font.body(14))
                .foregroundColor(DS.Color.textSecondary)
                .lineSpacing(4)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(DS.Color.accent.opacity(0.06))
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radius.medium)
                .stroke(DS.Color.accent.opacity(0.15), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
        .padding(.horizontal, 24)
        .padding(.bottom, 24)
    }

    // MARK: - Days List

    private var daysList: some View {
        VStack(spacing: 12) {
            ForEach(Array(week.days.enumerated()), id: \.element.id) { index, day in
                DayRowCard(day: day, dayIndex: index)
                    .onTapGesture {
                        selectedDay = day
                        showDaySheet = true
                    }
            }
        }
        .padding(.horizontal, 24)
    }
}

// MARK: - Week Chip

struct WeekChip: View {
    let weekNumber: Int
    let theme: String
    let isSelected: Bool
    let completedFraction: Double

    var body: some View {
        HStack(spacing: 6) {
            if completedFraction >= 1.0 {
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(DS.Color.success)
            }
            VStack(alignment: .leading, spacing: 1) {
                Text("Week \(weekNumber)")
                    .font(DS.Font.body(12, weight: isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? DS.Color.textPrimary : DS.Color.textSecondary)
                Text(theme)
                    .font(DS.Font.body(10))
                    .foregroundColor(DS.Color.textTertiary)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(isSelected ? DS.Color.surface : DS.Color.surfaceElevated)
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radius.small)
                .stroke(isSelected ? DS.Color.border : .clear, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.small))
        .shadow(color: isSelected ? .black.opacity(0.06) : .clear, radius: 6, y: 2)
    }
}

// MARK: - Stat Pill

struct StatPill: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 10))
                    .foregroundColor(color)
                Text(value)
                    .font(DS.Font.display(18))
                    .foregroundColor(DS.Color.textPrimary)
            }
            Text(label)
                .font(DS.Font.body(10))
                .foregroundColor(DS.Color.textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(DS.Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.small))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
    }
}

// MARK: - Day Row Card

struct DayRowCard: View {
    let day: WorkoutDay
    let dayIndex: Int

    var body: some View {
        HStack(spacing: 16) {
            // Day number column
            VStack(spacing: 2) {
                Text(day.shortDayLabel.prefix(3).uppercased())
                    .font(DS.Font.body(9, weight: .semibold))
                    .foregroundColor(DS.Color.textTertiary)
                    .tracking(0.5)
                Text("\(dayIndex + 1)")
                    .font(DS.Font.display(22))
                    .foregroundColor(day.isCompleted ? DS.Color.textTertiary : DS.Color.textPrimary)
            }
            .frame(width: 38)

            // Vertical accent line
            Rectangle()
                .fill(day.isCompleted ? DS.Color.success.opacity(0.4) : focusColor.opacity(0.5))
                .frame(width: 2)
                .frame(height: 60)

            // Content
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(day.title)
                        .font(DS.Font.body(16, weight: .medium))
                        .foregroundColor(day.isCompleted ? DS.Color.textSecondary : DS.Color.textPrimary)
                    Spacer()
                    if day.isCompleted {
                        CompletionBadge(small: true)
                    } else {
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12, weight: .light))
                            .foregroundColor(DS.Color.textTertiary)
                    }
                }

                Text(day.focus)
                    .font(DS.Font.body(12))
                    .foregroundColor(DS.Color.textSecondary)

                HStack(spacing: 8) {
                    TimeBadge(minutes: day.totalMinutes)
                    if day.bonusMinutes > 0 {
                        TimeBadge(minutes: day.bonusMinutes, isBonus: true)
                    }
                    Spacer()
                    Text("\(day.exercises.count) exercises")
                        .font(DS.Font.body(11))
                        .foregroundColor(DS.Color.textTertiary)
                }
            }
        }
        .padding(18)
        .background(day.isCompleted ? DS.Color.successLight : DS.Color.surface)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.medium))
        .shadow(color: .black.opacity(0.04), radius: 8, y: 2)
        .opacity(day.isCompleted ? 0.85 : 1)
    }

    private var focusColor: Color {
        // Pick a color based on day title
        let title = day.title.lowercased()
        if title.contains("core") { return DS.Color.accent }
        if title.contains("cardio") || title.contains("run") { return DS.Color.accentBlue }
        if title.contains("upper") || title.contains("strength") || title.contains("push") { return DS.Color.accentGreen }
        if title.contains("lower") { return DS.Color.accentOrange }
        if title.contains("recovery") || title.contains("stretch") { return DS.Color.accentPurple }
        return DS.Color.accent
    }
}
