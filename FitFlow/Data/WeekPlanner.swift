import Foundation

// MARK: - Week Plan Generator
// Generates 4 weeks of progressive programming tailored to profile:
// SI joint safe, postnatal core focus, knee-friendly, mid-40s

struct WeekPlanner {

    static func generateAllWeeks() -> [WeekPlan] {
        return [week1, week2, week3, week4]
    }

    // MARK: - Week 1: Foundation

    static var week1: WeekPlan {
        WeekPlan(
            weekNumber: 1,
            days: [
                // Day 1 - Mon: Core & Flexibility
                WorkoutDay(
                    dayNumber: 1,
                    title: "Core Foundation",
                    focus: "Deep core activation + stretching",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.gluteBridgeWarmup,
                        WorkoutLibrary.deadBug,
                        WorkoutLibrary.birdDog,
                        WorkoutLibrary.heelSlides,
                        WorkoutLibrary.childsPose,
                        WorkoutLibrary.hipFlexorStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.modifiedPlank),
                        bonus(WorkoutLibrary.sidelyingLegLift),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),

                // Day 2 - Tue: Light Cardio
                WorkoutDay(
                    dayNumber: 2,
                    title: "Cardio Boost",
                    focus: "Heart rate up, low impact",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.armCircles,
                        WorkoutLibrary.elliptical,
                        WorkoutLibrary.calfStretch,
                        WorkoutLibrary.seatedHamstringStretch,
                        WorkoutLibrary.shoulderChestStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.bikeIntervals),
                        bonus(WorkoutLibrary.neckShoulderStretch),
                    ]
                ),

                // Day 3 - Wed: Upper Body + Core
                WorkoutDay(
                    dayNumber: 3,
                    title: "Upper Body + Core",
                    focus: "Back, arms, posture correction",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.armCircles,
                        WorkoutLibrary.standingBandRow,
                        WorkoutLibrary.modifiedPushup,
                        WorkoutLibrary.paloffPress,
                        WorkoutLibrary.deadBug,
                        WorkoutLibrary.childsPose,
                        WorkoutLibrary.shoulderChestStretch,
                        WorkoutLibrary.neckShoulderStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.dumbbellRow),
                        bonus(WorkoutLibrary.thoracicOpener),
                        bonus(WorkoutLibrary.seatedHamstringStretch),
                    ]
                ),

                // Day 4 - Thu: Lower Body
                WorkoutDay(
                    dayNumber: 4,
                    title: "Lower Body Strength",
                    focus: "Glutes, legs, SI joint support",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.gluteBridgeWarmup,
                        WorkoutLibrary.squatBodyweight,
                        WorkoutLibrary.gluteBridge,
                        WorkoutLibrary.sidelyingLegLift,
                        WorkoutLibrary.pigeonPose,
                        WorkoutLibrary.hipFlexorStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.wallSit),
                        bonus(WorkoutLibrary.stepUpBodyweight),
                        bonus(WorkoutLibrary.calfStretch),
                    ]
                ),

                // Day 5 - Fri: Full Body + Stretch
                WorkoutDay(
                    dayNumber: 5,
                    title: "Full Body Flow",
                    focus: "Whole body + mobility",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.squatBodyweight,
                        WorkoutLibrary.standingMarchCore,
                        WorkoutLibrary.standingBandRow,
                        WorkoutLibrary.birdDog,
                        WorkoutLibrary.pigeonPose,
                        WorkoutLibrary.childsPose,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.treadmillWalkJog),
                        bonus(WorkoutLibrary.hipFlexorStretch),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),
            ],
            theme: "Foundation",
            weekNote: "Welcome! This week is all about learning movement patterns and waking up your deep core. Don't rush — technique matters far more than intensity at this stage. Your SI joint will thank you."
        )
    }

    // MARK: - Week 2: Building

    static var week2: WeekPlan {
        WeekPlan(
            weekNumber: 2,
            days: [
                WorkoutDay(
                    dayNumber: 1,
                    title: "Core + Stability",
                    focus: "Progress core, add balance",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.deadBug,
                        WorkoutLibrary.birdDog,
                        WorkoutLibrary.modifiedPlank,
                        WorkoutLibrary.paloffPress,
                        WorkoutLibrary.childsPose,
                        WorkoutLibrary.hipFlexorStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.gluteBridge),
                        bonus(WorkoutLibrary.sidelyingLegLift),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 2,
                    title: "Cardio + Core",
                    focus: "Intervals + core finish",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.armCircles,
                        WorkoutLibrary.treadmillWalkJog,
                        WorkoutLibrary.standingMarchCore,
                        WorkoutLibrary.calfStretch,
                        WorkoutLibrary.seatedHamstringStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.outdoorWalkJog),
                        bonus(WorkoutLibrary.pigeonPose),
                        bonus(WorkoutLibrary.shoulderChestStretch),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 3,
                    title: "Push + Pull",
                    focus: "Upper body strength",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.armCircles,
                        WorkoutLibrary.modifiedPushup,
                        WorkoutLibrary.standingBandRow,
                        WorkoutLibrary.latPulldown,
                        WorkoutLibrary.paloffPress,
                        WorkoutLibrary.shoulderChestStretch,
                        WorkoutLibrary.neckShoulderStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.dumbbellRow),
                        bonus(WorkoutLibrary.dumbbellShoulderPress),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 4,
                    title: "Lower Body Power",
                    focus: "Glutes + legs with resistance",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.gluteBridgeWarmup,
                        WorkoutLibrary.bandSquat,
                        WorkoutLibrary.gluteBridge,
                        WorkoutLibrary.sidelyingLegLift,
                        WorkoutLibrary.stepUpBodyweight,
                        WorkoutLibrary.pigeonPose,
                        WorkoutLibrary.hipFlexorStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.wallSit),
                        bonus(WorkoutLibrary.calfStretch),
                        bonus(WorkoutLibrary.seatedHamstringStretch),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 5,
                    title: "TRX Introduction",
                    focus: "TRX basics + core",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.trxSquat,
                        WorkoutLibrary.trxRow,
                        WorkoutLibrary.birdDog,
                        WorkoutLibrary.deadBug,
                        WorkoutLibrary.childsPose,
                        WorkoutLibrary.shoulderChestStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.modifiedPlank),
                        bonus(WorkoutLibrary.hipFlexorStretch),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),
            ],
            theme: "Building",
            weekNote: "You made it to Week 2! Start adding a little more intensity where it feels right. The TRX session on Friday is new — take it slow and use the angles that feel manageable."
        )
    }

    // MARK: - Week 3: Progressing

    static var week3: WeekPlan {
        WeekPlan(
            weekNumber: 3,
            days: [
                WorkoutDay(
                    dayNumber: 1,
                    title: "Core Challenge",
                    focus: "Harder core variations",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.deadBug,
                        WorkoutLibrary.modifiedPlank,
                        WorkoutLibrary.paloffPress,
                        WorkoutLibrary.birdDog,
                        WorkoutLibrary.sidelyingLegLift,
                        WorkoutLibrary.childsPose,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.gluteBridge),
                        bonus(WorkoutLibrary.heelSlides),
                        bonus(WorkoutLibrary.pigeonPose),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 2,
                    title: "Cardio Intervals",
                    focus: "Push the cardio a bit more",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.armCircles,
                        WorkoutLibrary.bikeIntervals,
                        WorkoutLibrary.standingMarchCore,
                        WorkoutLibrary.calfStretch,
                        WorkoutLibrary.seatedHamstringStretch,
                        WorkoutLibrary.shoulderChestStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.treadmillWalkJog),
                        bonus(WorkoutLibrary.pigeonPose),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 3,
                    title: "Strength Circuit",
                    focus: "Upper body + core circuit",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.armCircles,
                        WorkoutLibrary.latPulldown,
                        WorkoutLibrary.dumbbellRow,
                        WorkoutLibrary.modifiedPushup,
                        WorkoutLibrary.dumbbellShoulderPress,
                        WorkoutLibrary.paloffPress,
                        WorkoutLibrary.shoulderChestStretch,
                        WorkoutLibrary.neckShoulderStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.trxRow),
                        bonus(WorkoutLibrary.standingBandRow),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 4,
                    title: "Lower Body + TRX",
                    focus: "Legs with TRX support",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.gluteBridgeWarmup,
                        WorkoutLibrary.trxSquat,
                        WorkoutLibrary.stepUpBodyweight,
                        WorkoutLibrary.gluteBridge,
                        WorkoutLibrary.sidelyingLegLift,
                        WorkoutLibrary.pigeonPose,
                        WorkoutLibrary.calfStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.wallSit),
                        bonus(WorkoutLibrary.bandSquat),
                        bonus(WorkoutLibrary.hipFlexorStretch),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 5,
                    title: "Active Recovery Flow",
                    focus: "Mobility, stretch, gentle cardio",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.outdoorWalkJog,
                        WorkoutLibrary.childsPose,
                        WorkoutLibrary.pigeonPose,
                        WorkoutLibrary.hipFlexorStretch,
                        WorkoutLibrary.thoracicOpener,
                        WorkoutLibrary.shoulderChestStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.seatedHamstringStretch),
                        bonus(WorkoutLibrary.neckShoulderStretch),
                        bonus(WorkoutLibrary.calfStretch),
                    ]
                ),
            ],
            theme: "Progressing",
            weekNote: "Week 3 — you're building real momentum. Try increasing reps by 2 or adding one more set where it feels doable. Your core is waking up; posture should start feeling easier."
        )
    }

    // MARK: - Week 4: Stepping Up

    static var week4: WeekPlan {
        WeekPlan(
            weekNumber: 4,
            days: [
                WorkoutDay(
                    dayNumber: 1,
                    title: "Core Power",
                    focus: "Full core circuit",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.deadBug,
                        WorkoutLibrary.birdDog,
                        WorkoutLibrary.modifiedPlank,
                        WorkoutLibrary.paloffPress,
                        WorkoutLibrary.sidelyingLegLift,
                        WorkoutLibrary.childsPose,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.gluteBridge),
                        bonus(WorkoutLibrary.standingMarchCore),
                        bonus(WorkoutLibrary.pigeonPose),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 2,
                    title: "Run Day",
                    focus: "Push your jog further",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.treadmillWalkJog,
                        WorkoutLibrary.calfStretch,
                        WorkoutLibrary.hipFlexorStretch,
                        WorkoutLibrary.seatedHamstringStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.outdoorWalkJog),
                        bonus(WorkoutLibrary.pigeonPose),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 3,
                    title: "Upper Strength Push",
                    focus: "More load, same form",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.armCircles,
                        WorkoutLibrary.latPulldown,
                        WorkoutLibrary.trxRow,
                        WorkoutLibrary.dumbbellRow,
                        WorkoutLibrary.modifiedPushup,
                        WorkoutLibrary.dumbbellShoulderPress,
                        WorkoutLibrary.shoulderChestStretch,
                        WorkoutLibrary.neckShoulderStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.standingBandRow),
                        bonus(WorkoutLibrary.paloffPress),
                        bonus(WorkoutLibrary.thoracicOpener),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 4,
                    title: "Lower Body Circuit",
                    focus: "Glutes, legs, stability",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.hipCircles,
                        WorkoutLibrary.gluteBridgeWarmup,
                        WorkoutLibrary.bandSquat,
                        WorkoutLibrary.trxSquat,
                        WorkoutLibrary.stepUpBodyweight,
                        WorkoutLibrary.gluteBridge,
                        WorkoutLibrary.pigeonPose,
                        WorkoutLibrary.hipFlexorStretch,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.wallSit),
                        bonus(WorkoutLibrary.sidelyingLegLift),
                        bonus(WorkoutLibrary.calfStretch),
                    ]
                ),

                WorkoutDay(
                    dayNumber: 5,
                    title: "Total Body Finish",
                    focus: "Celebrate week 4 — full body",
                    totalMinutes: 20,
                    bonusMinutes: 10,
                    exercises: [
                        WorkoutLibrary.marchingInPlace,
                        WorkoutLibrary.catCow,
                        WorkoutLibrary.trxSquat,
                        WorkoutLibrary.trxRow,
                        WorkoutLibrary.modifiedPlank,
                        WorkoutLibrary.deadBug,
                        WorkoutLibrary.childsPose,
                        WorkoutLibrary.thoracicOpener,
                    ],
                    bonusExercises: [
                        bonus(WorkoutLibrary.gluteBridge),
                        bonus(WorkoutLibrary.pigeonPose),
                        bonus(WorkoutLibrary.hipFlexorStretch),
                    ]
                ),
            ],
            theme: "Stepping Up",
            weekNote: "Week 4 is your benchmark week. You've built a real foundation — notice how exercises that felt awkward in Week 1 feel familiar now. After this week, you can cycle back through with more weight and reps."
        )
    }

    private static func bonus(_ exercise: Exercise) -> Exercise {
        var e = exercise
        e.isBonus = true
        return e
    }
}
