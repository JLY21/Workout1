import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: WorkoutStore

    var body: some View {
        WeekOverviewView()
            .environmentObject(store)
    }
}

#Preview {
    ContentView()
        .environmentObject(WorkoutStore())
}
