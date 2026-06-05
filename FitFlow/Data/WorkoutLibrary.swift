import Foundation

// MARK: - Exercise Library
// All exercises are SI-joint safe, knee-friendly, core-focused for postnatal/mid-40s profile

struct WorkoutLibrary {

    // MARK: - Warm-Ups

    static let marchingInPlace = Exercise(
        name: "Marching in Place",
        category: .warmup,
        equipment: .none,
        duration: 60,
        instructions: [
            "Stand tall with feet hip-width apart and arms at your sides.",
            "Lift your right knee to hip height while swinging your left arm forward.",
            "Lower and alternate, lifting your left knee while swinging your right arm.",
            "Keep your core gently engaged and stand upright — no leaning back.",
            "Breathe naturally and find a comfortable rhythm."
        ],
        tips: ["Keep your pelvis neutral — don't tuck or arch.", "Imagine a string pulling the top of your head up."],
        musclesWorked: ["Hip flexors", "Core", "Glutes"],
        symbolName: "figure.walk",
        difficulty: .beginner
    )

    static let armCircles = Exercise(
        name: "Arm Circles & Shoulder Rolls",
        category: .warmup,
        equipment: .none,
        duration: 45,
        instructions: [
            "Stand with feet shoulder-width apart.",
            "Extend arms straight out to the sides at shoulder height.",
            "Make small forward circles for 15 seconds, then reverse for 15 seconds.",
            "Drop arms and roll both shoulders forward 5 times, then backward 5 times.",
            "Finish with 3 big, slow circles in each direction."
        ],
        tips: ["Move slowly and with intention — this is prep, not cardio."],
        musclesWorked: ["Shoulders", "Upper back", "Chest"],
        symbolName: "arrow.clockwise.circle",
        difficulty: .beginner
    )

    static let catCow = Exercise(
        name: "Cat-Cow",
        category: .warmup,
        equipment: .mat,
        sets: 1,
        reps: "8 slow breaths",
        restSeconds: 0,
        instructions: [
            "Come to hands and knees on your mat: wrists under shoulders, knees under hips.",
            "Inhale slowly: let your belly drop toward the floor, lift your tailbone and gaze gently up. This is Cow.",
            "Exhale slowly: round your spine toward the ceiling, tuck your chin and tailbone. This is Cat.",
            "Move fluidly with your breath — there is no rush.",
            "Keep the movement coming from your entire spine, not just the neck."
        ],
        tips: [
            "If your wrists are sensitive, make fists instead of flat palms.",
            "This is gold for your SI joint — take your time here."
        ],
        musclesWorked: ["Spine extensors", "Core", "Hip flexors"],
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let hipCircles = Exercise(
        name: "Standing Hip Circles",
        category: .warmup,
        equipment: .none,
        duration: 45,
        instructions: [
            "Stand with feet hip-width apart and hands on your hips.",
            "Draw large, slow circles with your hips — imagine stirring a bowl.",
            "Do 8 circles in one direction, then reverse.",
            "Keep your shoulders still; the movement comes entirely from your pelvis and hips.",
            "Move as slowly as feels good."
        ],
        tips: ["This gently mobilizes the SI joint and hip flexors — key prep for your workouts."],
        musclesWorked: ["Hips", "Lower back", "Glutes"],
        symbolName: "arrow.circlepath",
        difficulty: .beginner
    )

    static let gluteBridgeWarmup = Exercise(
        name: "Glute Bridge Warm-Up",
        category: .warmup,
        equipment: .mat,
        sets: 1,
        reps: "10 slow reps",
        restSeconds: 0,
        instructions: [
            "Lie on your back with knees bent, feet flat on the mat, hip-width apart.",
            "Press your feet into the mat and slowly lift your hips until your body forms a straight line from shoulders to knees.",
            "Squeeze your glutes at the top and hold for 2 seconds.",
            "Lower back down slowly — vertebra by vertebra.",
            "Breathe in on the way up, out on the way down."
        ],
        tips: [
            "Keep your feet close enough that you can almost touch them with your fingertips.",
            "Don't over-arch your lower back — squeeze your glutes to protect the SI joint."
        ],
        musclesWorked: ["Glutes", "Hamstrings", "Core"],
        symbolName: "figure.yoga",
        difficulty: .beginner
    )

    // MARK: - Core

    static let deadBug = Exercise(
        name: "Dead Bug",
        category: .core,
        equipment: .mat,
        sets: 2,
        reps: "8 per side",
        restSeconds: 20,
        instructions: [
            "Lie on your back with arms pointing straight up toward the ceiling and knees bent at 90° in the air (like a tabletop).",
            "Press your lower back gently into the mat and keep it there throughout.",
            "Slowly lower your right arm overhead toward the floor while simultaneously extending your left leg straight out — don't let either touch the ground.",
            "Breathe out as you extend. Pause when your arm and leg are about 6 inches from the floor.",
            "Slowly return to start and repeat on the opposite side (left arm, right leg).",
            "That is one full rep."
        ],
        tips: [
            "If your back arches off the mat at any point, shorten the range of motion.",
            "This is one of the safest core exercises for SI issues — it trains deep stability, not just surface muscles."
        ],
        musclesWorked: ["Transverse abdominis", "Deep core", "Obliques"],
        isLowBackSafe: true,
        symbolName: "figure.core.training",
        difficulty: .beginner
    )

    static let birdDog = Exercise(
        name: "Bird Dog",
        category: .core,
        equipment: .mat,
        sets: 2,
        reps: "8 per side",
        restSeconds: 20,
        instructions: [
            "Start on hands and knees: wrists under shoulders, knees under hips.",
            "Brace your core gently — imagine bracing for a light punch.",
            "Slowly extend your right arm forward and left leg back at the same time, reaching long.",
            "Hold for 2–3 seconds. Your hips should stay level — no rotating.",
            "Slowly bring your elbow and knee together under your body (bonus crunch!), then extend again.",
            "Complete all reps on one side, then switch."
        ],
        tips: [
            "Put a water bottle on your lower back — if it falls, your hips are rotating.",
            "This is the #1 exercise for SI joint rehab and core stability."
        ],
        musclesWorked: ["Erector spinae", "Glutes", "Core stabilizers", "Shoulders"],
        isLowBackSafe: true,
        symbolName: "figure.core.training",
        difficulty: .beginner
    )

    static let modifiedPlank = Exercise(
        name: "Modified Plank (Knees Down)",
        category: .core,
        equipment: .mat,
        sets: 3,
        reps: "20–30 sec hold",
        restSeconds: 30,
        instructions: [
            "Place your forearms on the mat, elbows directly under your shoulders.",
            "Lower your knees to the mat, keeping them hip-width apart.",
            "Lift your hips so your body forms a straight line from head to knees.",
            "Pull your belly button gently toward your spine.",
            "Keep your neck neutral — look at the floor just in front of your hands.",
            "Breathe steadily and hold for the allotted time."
        ],
        tips: [
            "Quality over time — 20 solid seconds beats 60 sloppy seconds.",
            "As this gets easier, work toward full plank on toes."
        ],
        musclesWorked: ["Core", "Shoulders", "Chest", "Transverse abdominis"],
        symbolName: "figure.core.training",
        difficulty: .beginner
    )

    static let sidelyingLegLift = Exercise(
        name: "Side-Lying Leg Lifts",
        category: .core,
        equipment: .mat,
        sets: 2,
        reps: "12 per side",
        restSeconds: 20,
        instructions: [
            "Lie on your right side, legs stacked, bottom arm extended or head resting on hand.",
            "Keep your top hip stacked directly above the bottom hip — no rolling back.",
            "Flex your top foot (toes toward your shin) and slowly raise your top leg to about 45°.",
            "Hold 1 second at the top, then lower slowly.",
            "After all reps, flip and repeat on the left side."
        ],
        tips: [
            "Resist the urge to roll your pelvis back as the leg lifts.",
            "Targets glute medius — critical for SI joint support and hip stability."
        ],
        musclesWorked: ["Glute medius", "Hip abductors", "Obliques"],
        isLowBackSafe: true,
        symbolName: "figure.yoga",
        difficulty: .beginner
    )

    static let gluteBridge = Exercise(
        name: "Glute Bridge",
        category: .core,
        equipment: .mat,
        sets: 3,
        reps: "12",
        restSeconds: 30,
        instructions: [
            "Lie on your back with knees bent, feet flat on the mat, hip-width apart.",
            "Arms rest at your sides, palms facing down.",
            "Inhale to prepare. Exhale and press through your heels to lift your hips.",
            "Squeeze your glutes firmly at the top. Hold for 2 seconds.",
            "Lower slowly back to the mat. That's one rep."
        ],
        tips: [
            "Drive through your heels, not your toes.",
            "Don't hyperextend your lower back — the squeeze keeps your SI joint protected."
        ],
        musclesWorked: ["Glutes", "Hamstrings", "Core", "Hip flexors (stretch)"],
        isLowBackSafe: true,
        symbolName: "figure.yoga",
        difficulty: .beginner
    )

    static let standingMarchCore = Exercise(
        name: "Standing March with Core Brace",
        category: .core,
        equipment: .none,
        duration: 60,
        instructions: [
            "Stand tall near a wall if needed for light balance support.",
            "Gently brace your core — think 'soft corset,' not sucking in.",
            "Lift your right knee to hip height, hold 2 seconds, then lower.",
            "Alternate legs slowly and deliberately.",
            "Keep your torso completely still as your legs move."
        ],
        tips: ["The stillness of your torso is the workout — your core works to keep you upright."],
        musclesWorked: ["Deep core", "Hip flexors", "Glutes"],
        isLowBackSafe: true,
        symbolName: "figure.walk",
        difficulty: .beginner
    )

    static let heelSlides = Exercise(
        name: "Heel Slides",
        category: .core,
        equipment: .mat,
        sets: 2,
        reps: "10 per side",
        restSeconds: 15,
        instructions: [
            "Lie on your back, knees bent, feet flat. Press your lower back into the mat.",
            "Slowly slide your right heel away from you until your leg is nearly straight.",
            "Keep your lower back pressed to the mat the entire time — this is key.",
            "Slide the heel back in. Switch sides.",
            "If your back lifts, bend the knee less far on the slide."
        ],
        tips: ["Excellent postnatal core exercise — retrains the deep stabilizers safely."],
        musclesWorked: ["Transverse abdominis", "Hip flexors", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.yoga",
        difficulty: .beginner
    )

    static let paloffPress = Exercise(
        name: "Pallof Press (Band)",
        category: .core,
        equipment: .resistanceBand,
        sets: 2,
        reps: "10 per side",
        restSeconds: 30,
        instructions: [
            "Anchor your resistance band to a door handle or stable post at chest height.",
            "Stand sideways to the anchor, feet shoulder-width apart, 2–3 feet from the anchor.",
            "Hold the band with both hands at your chest. The band will want to pull you sideways.",
            "Brace your core and press your hands straight out in front of you — hold 2 seconds.",
            "Return to chest. This is one rep. Complete all reps, then rotate 180° and repeat on the other side."
        ],
        tips: [
            "The goal is to resist rotation — not move. Your core works isometrically.",
            "Don't let your body twist toward the anchor."
        ],
        musclesWorked: ["Obliques", "Transverse abdominis", "Anti-rotation core"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.functional",
        difficulty: .beginner
    )

    // MARK: - Strength

    static let squatBodyweight = Exercise(
        name: "Bodyweight Squat",
        category: .strength,
        equipment: .none,
        sets: 3,
        reps: "12",
        restSeconds: 45,
        instructions: [
            "Stand with feet slightly wider than hip-width, toes turned out slightly.",
            "Hold your arms out in front for balance, or place hands on hips.",
            "Inhale and push your hips back as if sitting into a chair behind you.",
            "Lower until thighs are parallel to the floor (or as far as is comfortable).",
            "Keep your chest lifted and knees tracking over your second toe.",
            "Press through your heels to stand back up. Exhale on the way up."
        ],
        tips: [
            "Keep your weight in your heels — you should be able to wiggle your toes.",
            "Never let your knees collapse inward — push them out gently."
        ],
        musclesWorked: ["Quads", "Glutes", "Hamstrings", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.traditional",
        difficulty: .beginner
    )

    static let bandSquat = Exercise(
        name: "Resistance Band Squat",
        category: .strength,
        equipment: .resistanceBand,
        sets: 3,
        reps: "12",
        restSeconds: 45,
        instructions: [
            "Step both feet onto the center of the resistance band, hip-width apart.",
            "Hold the ends of the band at shoulder height, palms facing forward.",
            "Lower into a squat: hips back, chest up, knees tracking over toes.",
            "Press through your heels to stand, powering up against the band.",
            "Squeeze your glutes at the top."
        ],
        tips: ["The band adds light resistance without loading the spine — great for SI safety."],
        musclesWorked: ["Quads", "Glutes", "Hamstrings", "Shoulders"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.traditional",
        difficulty: .beginner
    )

    static let wallSit = Exercise(
        name: "Wall Sit",
        category: .strength,
        equipment: .none,
        sets: 3,
        reps: "20–30 sec hold",
        restSeconds: 45,
        instructions: [
            "Stand with your back flat against a smooth wall.",
            "Walk your feet out about 2 feet and slide down until your thighs are parallel to the floor.",
            "Your knees should be directly above your ankles — not past your toes.",
            "Press your entire back against the wall and hold.",
            "Breathe steadily. Don't hold your breath."
        ],
        tips: ["This is pure quad and glute time under tension — more effective than it looks."],
        musclesWorked: ["Quads", "Glutes", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.traditional",
        difficulty: .beginner
    )

    static let modifiedPushup = Exercise(
        name: "Modified Push-Up (Knees Down)",
        category: .strength,
        equipment: .mat,
        sets: 3,
        reps: "8–10",
        restSeconds: 45,
        instructions: [
            "Start on your knees and hands, hands slightly wider than shoulder-width.",
            "Walk your hands forward and lift your feet off the ground so your body is in a diagonal line from head to knee.",
            "Lower your chest toward the floor, keeping elbows at about 45° from your body.",
            "Push back up to start. Keep your core engaged throughout.",
            "Don't let your hips sag or your lower back arch."
        ],
        tips: [
            "As strength builds, work toward a full push-up on toes.",
            "Your chest should nearly touch the mat before pushing back."
        ],
        musclesWorked: ["Chest", "Triceps", "Shoulders", "Core"],
        symbolName: "figure.strengthtraining.traditional",
        difficulty: .beginner
    )

    static let dumbbellRow = Exercise(
        name: "Dumbbell Row",
        category: .strength,
        equipment: .dumbbell,
        sets: 3,
        reps: "10 per side",
        restSeconds: 45,
        instructions: [
            "Place your right hand and right knee on a bench or couch for support.",
            "Hold a light dumbbell (5–8 lbs to start) in your left hand, arm hanging straight down.",
            "Keep your back flat — parallel to the floor — and core gently braced.",
            "Pull the dumbbell up toward your hip, leading with your elbow.",
            "Squeeze your back muscles at the top. Lower slowly.",
            "Complete all reps, then switch sides."
        ],
        tips: [
            "Think about pulling your elbow to the ceiling, not just lifting the weight.",
            "Keep your shoulder blade moving — not just your arm."
        ],
        musclesWorked: ["Lats", "Rhomboids", "Biceps", "Core"],
        isLowBackSafe: true,
        symbolName: "dumbbell",
        difficulty: .beginner
    )

    static let latPulldown = Exercise(
        name: "Lat Pulldown (Machine)",
        category: .strength,
        equipment: .machine,
        sets: 3,
        reps: "12",
        restSeconds: 60,
        instructions: [
            "Adjust the thigh pad to fit snugly over your legs. Sit tall.",
            "Grip the bar wider than shoulder-width, palms facing away.",
            "Lean back slightly — about 15° — and brace your core.",
            "Pull the bar down to your upper chest, driving your elbows down and back.",
            "Squeeze your back muscles at the bottom. Slowly return to the start — resist the weight on the way up.",
            "Start with a light weight (30–40 lbs). Form matters more than load."
        ],
        tips: [
            "Don't pull behind your neck — front-of-chest is safer and more effective.",
            "The slow return is half the workout."
        ],
        musclesWorked: ["Lats", "Biceps", "Rear deltoids", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.functional",
        difficulty: .beginner
    )

    static let standingBandRow = Exercise(
        name: "Standing Band Row",
        category: .strength,
        equipment: .resistanceBand,
        sets: 3,
        reps: "12",
        restSeconds: 45,
        instructions: [
            "Anchor resistance band to a door handle or loop around a stable post at waist height.",
            "Hold one end in each hand and walk back until the band has tension.",
            "Stand with feet hip-width apart, slight bend in knees, tall posture.",
            "Pull both hands toward your ribcage, squeezing your shoulder blades together.",
            "Hold 1 second. Slowly extend arms back to start.",
            "Maintain upright posture throughout — don't lean back to row."
        ],
        tips: ["Great posture exercise — it counteracts the forward slump of daily life."],
        musclesWorked: ["Rhomboids", "Lats", "Biceps", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.functional",
        difficulty: .beginner
    )

    static let dumbbellShoulderPress = Exercise(
        name: "Seated Dumbbell Shoulder Press",
        category: .strength,
        equipment: .dumbbell,
        sets: 3,
        reps: "10",
        restSeconds: 45,
        instructions: [
            "Sit on a sturdy chair or bench with back support. Hold a dumbbell in each hand (5–8 lbs).",
            "Raise dumbbells to shoulder height, palms facing forward, elbows at 90°.",
            "Brace your core and press the weights straight up overhead until arms are nearly extended.",
            "Lower slowly back to the start position.",
            "Keep your lower back pressed into the chair — don't arch."
        ],
        tips: ["Seated pressing protects your lower back while building shoulder strength."],
        musclesWorked: ["Deltoids", "Triceps", "Upper traps", "Core"],
        isLowBackSafe: true,
        symbolName: "dumbbell",
        difficulty: .beginner
    )

    static let stepUpBodyweight = Exercise(
        name: "Step-Up (Bodyweight)",
        category: .strength,
        equipment: .none,
        sets: 3,
        reps: "10 per leg",
        restSeconds: 45,
        instructions: [
            "Find a stair step or sturdy surface about knee height.",
            "Place your right foot fully on the step.",
            "Press through your right heel to step up, bringing your left foot up alongside.",
            "Slowly lower your left foot back down, then your right foot. That's one rep.",
            "Complete all reps leading with the right, then switch to lead with the left."
        ],
        tips: [
            "The key is pressing through the heel of the foot that's on the step.",
            "Keep your torso upright — don't lean forward."
        ],
        musclesWorked: ["Quads", "Glutes", "Hamstrings", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.stairs",
        difficulty: .beginner
    )

    static let trxRow = Exercise(
        name: "TRX Row",
        category: .strength,
        equipment: .trx,
        sets: 3,
        reps: "10–12",
        restSeconds: 45,
        instructions: [
            "Adjust TRX straps to mid-length. Stand facing the anchor point.",
            "Hold both handles with palms facing each other, arms extended.",
            "Walk your feet toward the anchor until your body is at a 45° angle (more angle = easier).",
            "Keep your body in a straight line from head to heels — like a reverse plank.",
            "Pull your chest up toward the handles, driving elbows back past your ribcage.",
            "Slowly extend arms back to start. That's one rep."
        ],
        tips: [
            "Beginner: stand more upright (less angle). As you get stronger, walk feet forward.",
            "This is one of the most effective back exercises you can do with TRX."
        ],
        musclesWorked: ["Lats", "Rhomboids", "Biceps", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.functional",
        difficulty: .beginner
    )

    static let trxSquat = Exercise(
        name: "TRX Squat",
        category: .strength,
        equipment: .trx,
        sets: 3,
        reps: "12",
        restSeconds: 45,
        instructions: [
            "Adjust TRX straps to mid-length. Stand facing the anchor, holding both handles.",
            "Hold the handles at chest height with elbows bent.",
            "Push your hips back and lower into a deep squat, allowing arms to extend.",
            "The TRX supports you — use it to find your balance and sit deeper than usual.",
            "Press through heels to stand, pulling slightly on the handles to help.",
            "Great for depth and balance without loading the spine."
        ],
        tips: ["Using TRX lets you squat deeper with proper form — it's like training wheels for squats."],
        musclesWorked: ["Quads", "Glutes", "Hamstrings", "Core"],
        isLowBackSafe: true,
        symbolName: "figure.strengthtraining.functional",
        difficulty: .beginner
    )

    // MARK: - Cardio

    static let treadmillWalkJog = Exercise(
        name: "Treadmill Walk/Jog Intervals",
        category: .cardio,
        equipment: .treadmill,
        duration: 600,
        instructions: [
            "Start at a comfortable walking pace (2.5–3.5 mph) for 2 minutes to ease in.",
            "Increase to a light jog (4.5–5.5 mph) for 1 minute.",
            "Return to a walk for 1 minute.",
            "Repeat the jog/walk cycle 3–4 times.",
            "Finish with a 1-minute easy walk cool-down."
        ],
        tips: [
            "Keep your stride comfortable — you should be able to hold a conversation.",
            "Slight incline (1–2%) mimics outdoor running and is easier on the knees."
        ],
        musclesWorked: ["Full body", "Cardiovascular system"],
        isLowBackSafe: true,
        symbolName: "figure.run",
        difficulty: .beginner
    )

    static let elliptical = Exercise(
        name: "Elliptical — Steady State",
        category: .cardio,
        equipment: .elliptical,
        duration: 600,
        instructions: [
            "Set resistance to level 3–5 to start.",
            "Hold the moving handles and push/pull to engage your upper body too.",
            "Maintain an upright posture — don't lean heavily on the handlebars.",
            "Keep a smooth, steady rhythm for the full duration.",
            "Aim for 130–150 steps per minute."
        ],
        tips: [
            "No impact on knees or SI joint — excellent cardio option for your profile.",
            "Focus on pushing through your full foot, not just your toes."
        ],
        musclesWorked: ["Quads", "Glutes", "Hamstrings", "Core", "Upper body"],
        isLowBackSafe: true,
        symbolName: "figure.elliptical",
        difficulty: .beginner
    )

    static let bikeIntervals = Exercise(
        name: "Bike — Intervals",
        category: .cardio,
        equipment: .bike,
        duration: 600,
        instructions: [
            "Warm up at easy pace (RPE 3/10) for 2 minutes.",
            "Pedal at moderate effort (RPE 6/10) for 1 minute.",
            "Ease off to recovery pace (RPE 3/10) for 1 minute.",
            "Repeat 3 times.",
            "Finish with 2 minutes easy cool-down."
        ],
        tips: [
            "Adjust seat so your knee has a slight bend at the bottom of each pedal stroke.",
            "Zero impact on joints — ideal on days your body needs some extra kindness."
        ],
        musclesWorked: ["Quads", "Glutes", "Calves", "Cardiovascular system"],
        isLowBackSafe: true,
        symbolName: "figure.outdoor.cycle",
        difficulty: .beginner
    )

    static let outdoorWalkJog = Exercise(
        name: "Outdoor Walk/Jog",
        category: .cardio,
        equipment: .outdoor,
        duration: 600,
        instructions: [
            "Start with a 2-minute brisk walk.",
            "Jog at an easy, conversational pace for 2 minutes.",
            "Walk for 1 minute.",
            "Repeat jog/walk 2–3 more times based on how you feel.",
            "Finish with a 2-minute walk."
        ],
        tips: [
            "Run on grass or a soft path if possible — easier on your knees.",
            "Keep your gaze forward and shoulders relaxed, not hunched up to your ears."
        ],
        musclesWorked: ["Full body", "Cardiovascular system"],
        isLowBackSafe: true,
        symbolName: "figure.run",
        difficulty: .beginner
    )

    // MARK: - Stretches / Recovery

    static let hipFlexorStretch = Exercise(
        name: "Hip Flexor Stretch (Kneeling)",
        category: .stretch,
        equipment: .mat,
        sets: 1,
        reps: "30 sec each side",
        restSeconds: 0,
        instructions: [
            "Kneel on your mat. Step your right foot forward so your right knee is directly above your ankle.",
            "Your left knee stays on the mat. Place hands on your right thigh.",
            "Gently shift your weight forward until you feel a stretch at the front of your left hip.",
            "Tuck your pelvis slightly (squeeze left glute) to deepen the stretch safely.",
            "Hold 30 seconds. Breathe. Switch sides."
        ],
        tips: [
            "This counteracts hours of sitting and is critical for SI joint health.",
            "If your knee is uncomfortable, fold your mat for extra cushion."
        ],
        musclesWorked: ["Hip flexors", "Quad stretch", "Psoas"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let childsPose = Exercise(
        name: "Child's Pose",
        category: .stretch,
        equipment: .mat,
        sets: 1,
        reps: "45 sec hold",
        restSeconds: 0,
        instructions: [
            "Kneel on your mat, big toes touching, knees about hip-width apart.",
            "Sit back toward your heels and extend your arms forward on the mat.",
            "Lower your forehead to the mat (or rest it on your stacked hands).",
            "Let your chest drop heavy toward the floor.",
            "Breathe deeply into your back — feel it expand on each inhale."
        ],
        tips: ["A perfect reset for your lower back and spine after any strength work."],
        musclesWorked: ["Spine", "Hips", "Shoulders", "Lower back"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let pigeonPose = Exercise(
        name: "Figure-Four Stretch (Supine Pigeon)",
        category: .stretch,
        equipment: .mat,
        sets: 1,
        reps: "45 sec each side",
        restSeconds: 0,
        instructions: [
            "Lie on your back with knees bent and feet flat on the mat.",
            "Cross your right ankle over your left knee, making a figure-4 shape.",
            "Either stay here, or gently pull both legs toward your chest by interlacing hands behind your left thigh.",
            "You should feel a stretch in your right hip and glute.",
            "Hold 45 seconds. Breathe. Switch sides."
        ],
        tips: [
            "This is the safest version of pigeon pose — no pressure on the SI joint.",
            "The more you pull your legs in, the deeper the stretch — go at your own pace."
        ],
        musclesWorked: ["Piriformis", "Glutes", "Hip external rotators"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let thoracicOpener = Exercise(
        name: "Thoracic Spine Opener",
        category: .stretch,
        equipment: .mat,
        sets: 1,
        reps: "8 per side",
        restSeconds: 0,
        instructions: [
            "Lie on your side with knees bent and stacked, arms extended straight in front of you, palms together.",
            "Slowly open your top arm, sweeping it across your body toward the floor behind you.",
            "Let your chest and upper back rotate — your lower body stays still.",
            "Follow your hand with your gaze.",
            "Hold a moment at the end range, then slowly return. Repeat 8 times, then switch sides."
        ],
        tips: [
            "This targets your mid-back mobility — key for posture correction.",
            "Only your upper body rotates — your hips and knees stay stacked."
        ],
        musclesWorked: ["Thoracic spine", "Chest", "Shoulders"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let seatedHamstringStretch = Exercise(
        name: "Seated Hamstring Stretch",
        category: .stretch,
        equipment: .mat,
        sets: 1,
        reps: "30 sec each side",
        restSeconds: 0,
        instructions: [
            "Sit on your mat with your right leg extended and left knee bent, foot flat on the mat.",
            "Sit up tall — don't round your lower back.",
            "Hinge forward from your hips (not your waist) toward your right foot.",
            "Reach for your ankle or shin and hold where you feel a gentle stretch.",
            "Hold 30 seconds. Switch legs."
        ],
        tips: ["Sitting tall before hinging prevents lower back rounding and targets the hamstring correctly."],
        musclesWorked: ["Hamstrings", "Lower back (gentle)"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let shoulderChestStretch = Exercise(
        name: "Doorway Chest & Shoulder Stretch",
        category: .stretch,
        equipment: .none,
        sets: 1,
        reps: "30 sec hold",
        restSeconds: 0,
        instructions: [
            "Stand in a doorway and place both forearms on the door frame, elbows at shoulder height.",
            "Step one foot forward through the doorway.",
            "Gently lean your chest forward through the door frame until you feel a stretch across your chest and front of shoulders.",
            "Stand tall — don't let your lower back arch excessively.",
            "Hold 30 seconds. Breathe."
        ],
        tips: ["Excellent posture exercise — opens up the chest that rounds forward from sitting."],
        musclesWorked: ["Pectorals", "Anterior deltoids", "Chest"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let calfStretch = Exercise(
        name: "Standing Calf Stretch",
        category: .stretch,
        equipment: .none,
        sets: 1,
        reps: "30 sec each side",
        restSeconds: 0,
        instructions: [
            "Stand facing a wall, hands on the wall for support.",
            "Step your right foot back about 2 feet, keeping it flat on the floor.",
            "Bend your left (front) knee slightly and press your right heel into the floor.",
            "You should feel a stretch up the back of your right calf.",
            "Hold 30 seconds. Switch legs."
        ],
        tips: ["For a deeper stretch, keep the back knee straight. For the lower calf, slightly bend it."],
        musclesWorked: ["Gastrocnemius", "Soleus"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )

    static let neckShoulderStretch = Exercise(
        name: "Neck & Upper Trap Stretch",
        category: .stretch,
        equipment: .none,
        sets: 1,
        reps: "20 sec each side",
        restSeconds: 0,
        instructions: [
            "Sit or stand tall.",
            "Drop your right ear toward your right shoulder.",
            "Optionally, place your right hand gently on your head for a light additional stretch — never pull.",
            "Hold 20 seconds. You should feel a stretch up the left side of your neck.",
            "Slowly return to center and repeat on the left side."
        ],
        tips: ["Do this after any screen time or after any upper body workout."],
        musclesWorked: ["Upper trapezius", "Neck", "Levator scapulae"],
        isLowBackSafe: true,
        symbolName: "figure.flexibility",
        difficulty: .beginner
    )
}
