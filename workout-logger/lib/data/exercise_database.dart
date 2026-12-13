// Pre-populated Exercise Database with Muscle Activation Percentages

import '../models/models.dart';

// Muscle Group IDs
class MuscleGroups {
  static const chest = 'chest';
  static const upperChest = 'upper_chest';
  static const back = 'back';
  static const lats = 'lats';
  static const lowerBack = 'lower_back';
  static const shoulders = 'shoulders';
  static const frontDelts = 'front_delts';
  static const sideDelts = 'side_delts';
  static const rearDelts = 'rear_delts';
  static const biceps = 'biceps';
  static const triceps = 'triceps';
  static const forearms = 'forearms';
  static const quads = 'quads';
  static const hamstrings = 'hamstrings';
  static const glutes = 'glutes';
  static const calves = 'calves';
  static const core = 'core';
  static const traps = 'traps';
  static const abs = 'abs';
  static const obliques = 'obliques';
  static const abductors = 'abductors';
  static const adductors = 'adductors';
  static const forearmAnterior = 'forearm_anterior';
  static const forearmPosterior = 'forearm_posterior';
  static const neckFront = 'neck_front';
  static const neckSide = 'neck_side';
  static const neckBack = 'neck_back';

  static List<MuscleGroup> getAll() => [
    MuscleGroup(id: chest, name: 'Pecho'),
    MuscleGroup(id: upperChest, name: 'Pecho superior'),
    MuscleGroup(id: back, name: 'Espalda'),
    MuscleGroup(id: lats, name: 'Dorsales'),
    MuscleGroup(id: lowerBack, name: 'Espalda baja'),
    MuscleGroup(id: shoulders, name: 'Hombros'),
    MuscleGroup(id: frontDelts, name: 'Deltoides anteriores'),
    MuscleGroup(id: sideDelts, name: 'Deltoides laterales'),
    MuscleGroup(id: rearDelts, name: 'Deltoides posteriores'),
    MuscleGroup(id: biceps, name: 'Bíceps'),
    MuscleGroup(id: triceps, name: 'Tríceps'),
    MuscleGroup(id: forearms, name: 'Antebrazos'),
    MuscleGroup(id: quads, name: 'Cuádriceps'),
    MuscleGroup(id: hamstrings, name: 'Isquiotibiales'),
    MuscleGroup(id: glutes, name: 'Glúteos'),
    MuscleGroup(id: calves, name: 'Gemelos'),
    MuscleGroup(id: core, name: 'Zona media'),
    MuscleGroup(id: traps, name: 'Trapecios'),
    MuscleGroup(id: abs, name: 'Abdominales'),
    MuscleGroup(id: obliques, name: 'Oblicuos'),
    MuscleGroup(id: abductors, name: 'Abductores de cadera'),
    MuscleGroup(id: adductors, name: 'Aductores de cadera'),
    MuscleGroup(id: forearmAnterior, name: 'Flexores del antebrazo'),
    MuscleGroup(id: forearmPosterior, name: 'Extensores del antebrazo'),
    MuscleGroup(id: neckFront, name: 'Cuello anterior'),
    MuscleGroup(id: neckSide, name: 'Cuello lateral'),
    MuscleGroup(id: neckBack, name: 'Cuello posterior'),
  ];

  static Map<String, String> get names => {
    chest: 'Pecho',
    upperChest: 'Pecho superior',
    back: 'Espalda',
    lats: 'Dorsales',
    lowerBack: 'Espalda baja',
    shoulders: 'Hombros',
    frontDelts: 'Deltoides anteriores',
    sideDelts: 'Deltoides laterales',
    rearDelts: 'Deltoides posteriores',
    biceps: 'Bíceps',
    triceps: 'Tríceps',
    forearms: 'Antebrazos',
    quads: 'Cuádriceps',
    hamstrings: 'Isquiotibiales',
    glutes: 'Glúteos',
    calves: 'Gemelos',
    core: 'Zona media',
    traps: 'Trapecios',
    abs: 'Abdominales',
    obliques: 'Oblicuos',
    abductors: 'Abductores de cadera',
    adductors: 'Aductores de cadera',
    forearmAnterior: 'Flexores del antebrazo',
    forearmPosterior: 'Extensores del antebrazo',
    neckFront: 'Cuello anterior',
    neckSide: 'Cuello lateral',
    neckBack: 'Cuello posterior',
  };
}

// Pre-populated exercises database
class ExerciseDatabase {
  static List<Exercise> getAll() => [
    // ==================== CHEST ====================
    Exercise(
      id: 'bench_press',
      name: 'Press de banca',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.chest, activationPercentage: 70),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 30),
        MuscleActivation(muscleGroupId: MuscleGroups.frontDelts, activationPercentage: 20),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'incline_bench_press',
      name: 'Press de banca inclinado',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.upperChest, activationPercentage: 65),
        MuscleActivation(muscleGroupId: MuscleGroups.frontDelts, activationPercentage: 30),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 25),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'dumbbell_bench_press',
      name: 'Press de banca con mancuernas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.chest, activationPercentage: 75),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 25),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'incline_dumbbell_press',
      name: 'Press inclinado con mancuernas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.upperChest, activationPercentage: 70),
        MuscleActivation(muscleGroupId: MuscleGroups.frontDelts, activationPercentage: 25),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 20),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'cable_fly',
      name: 'Aperturas en polea',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.chest, activationPercentage: 85),
      ],
      category: 'isolation',
      availableHandles: ['Agarres en D', 'Unilateral'],
    ),
    Exercise(
      id: 'pec_deck',
      name: 'Aperturas en máquina (peck deck)',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.chest, activationPercentage: 90),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'push_ups',
      name: 'Flexiones',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.chest, activationPercentage: 60),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 35),
        MuscleActivation(muscleGroupId: MuscleGroups.frontDelts, activationPercentage: 25),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'dips',
      name: 'Fondos',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.chest, activationPercentage: 55),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 45),
        MuscleActivation(muscleGroupId: MuscleGroups.frontDelts, activationPercentage: 20),
      ],
      category: 'compound',
    ),

    // ==================== BACK ====================
    Exercise(
      id: 'lat_pulldown',
      name: 'Jalón al pecho',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.lats, activationPercentage: 75),
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 35),
        MuscleActivation(muscleGroupId: MuscleGroups.rearDelts, activationPercentage: 15),
      ],
      category: 'compound',
      availableHandles: ['Barra ancha', 'Barra en V de agarre cerrado', 'Agarres neutros'],
    ),
    Exercise(
      id: 'pull_ups',
      name: 'Dominadas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.lats, activationPercentage: 80),
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 40),
        MuscleActivation(muscleGroupId: MuscleGroups.rearDelts, activationPercentage: 15),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'chin_ups',
      name: 'Dominadas supinas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.lats, activationPercentage: 70),
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 50),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'barbell_row',
      name: 'Remo con barra',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.back, activationPercentage: 70),
        MuscleActivation(muscleGroupId: MuscleGroups.lats, activationPercentage: 50),
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 30),
        MuscleActivation(muscleGroupId: MuscleGroups.rearDelts, activationPercentage: 20),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'dumbbell_row',
      name: 'Remo con mancuerna',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.back, activationPercentage: 70),
        MuscleActivation(muscleGroupId: MuscleGroups.lats, activationPercentage: 55),
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 30),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'seated_cable_row',
      name: 'Remo sentado en polea',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.back, activationPercentage: 70),
        MuscleActivation(muscleGroupId: MuscleGroups.lats, activationPercentage: 50),
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 25),
      ],
      category: 'compound',
      availableHandles: ['Barra en V', 'Barra recta', 'Agarres en D'],
    ),
    Exercise(
      id: 't_bar_row',
      name: 'Remo en T',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.back, activationPercentage: 75),
        MuscleActivation(muscleGroupId: MuscleGroups.lats, activationPercentage: 45),
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 25),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'deadlift',
      name: 'Peso muerto',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.lowerBack, activationPercentage: 50),
        MuscleActivation(muscleGroupId: MuscleGroups.glutes, activationPercentage: 50),
        MuscleActivation(muscleGroupId: MuscleGroups.hamstrings, activationPercentage: 40),
        MuscleActivation(muscleGroupId: MuscleGroups.quads, activationPercentage: 25),
        MuscleActivation(muscleGroupId: MuscleGroups.traps, activationPercentage: 20),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'face_pull',
      name: 'Tirón a la cara',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.rearDelts, activationPercentage: 80),
        MuscleActivation(muscleGroupId: MuscleGroups.traps, activationPercentage: 30),
        MuscleActivation(muscleGroupId: MuscleGroups.back, activationPercentage: 20),
      ],
      category: 'isolation',
      availableHandles: ['Cuerda', 'Barra en V'],
    ),

    // ==================== SHOULDERS ====================
    Exercise(
      id: 'overhead_press',
      name: 'Press militar',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.shoulders, activationPercentage: 75),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 30),
        MuscleActivation(muscleGroupId: MuscleGroups.upperChest, activationPercentage: 15),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'dumbbell_shoulder_press',
      name: 'Press de hombros con mancuernas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.shoulders, activationPercentage: 80),
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 25),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'lateral_raise',
      name: 'Elevación lateral',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.sideDelts, activationPercentage: 90),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'front_raise',
      name: 'Elevación frontal',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.frontDelts, activationPercentage: 90),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'rear_delt_fly',
      name: 'Aperturas para deltoides posteriores',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.rearDelts, activationPercentage: 85),
        MuscleActivation(muscleGroupId: MuscleGroups.traps, activationPercentage: 20),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'shrugs',
      name: 'Encogimientos de hombros',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.traps, activationPercentage: 95),
      ],
      category: 'isolation',
    ),

    // ==================== LEGS ====================
    Exercise(
      id: 'squat',
      name: 'Sentadilla',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.quads, activationPercentage: 65),
        MuscleActivation(muscleGroupId: MuscleGroups.glutes, activationPercentage: 50),
        MuscleActivation(muscleGroupId: MuscleGroups.hamstrings, activationPercentage: 25),
        MuscleActivation(muscleGroupId: MuscleGroups.core, activationPercentage: 20),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'leg_press',
      name: 'Prensa de piernas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.quads, activationPercentage: 80),
        MuscleActivation(muscleGroupId: MuscleGroups.glutes, activationPercentage: 35),
        MuscleActivation(muscleGroupId: MuscleGroups.hamstrings, activationPercentage: 15),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'leg_extension',
      name: 'Extensión de piernas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.quads, activationPercentage: 95),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'leg_curl',
      name: 'Curl femoral',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.hamstrings, activationPercentage: 90),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'romanian_deadlift',
      name: 'Peso muerto rumano',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.hamstrings, activationPercentage: 75),
        MuscleActivation(muscleGroupId: MuscleGroups.glutes, activationPercentage: 50),
        MuscleActivation(muscleGroupId: MuscleGroups.lowerBack, activationPercentage: 30),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'lunges',
      name: 'Zancadas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.quads, activationPercentage: 60),
        MuscleActivation(muscleGroupId: MuscleGroups.glutes, activationPercentage: 55),
        MuscleActivation(muscleGroupId: MuscleGroups.hamstrings, activationPercentage: 25),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'hip_thrust',
      name: 'Empuje de cadera (hip thrust)',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.glutes, activationPercentage: 90),
        MuscleActivation(muscleGroupId: MuscleGroups.hamstrings, activationPercentage: 25),
      ],
      category: 'compound',
    ),
    Exercise(
      id: 'calf_raise',
      name: 'Elevación de gemelos',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.calves, activationPercentage: 95),
      ],
      category: 'isolation',
    ),

    // ==================== ARMS ====================
    Exercise(
      id: 'bicep_curl',
      name: 'Curl de bíceps',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 95),
      ],
      category: 'isolation',
      availableHandles: ['Barra', 'Mancuerna', 'Barra Z', 'Cuerda de polea'],
    ),
    Exercise(
      id: 'hammer_curl',
      name: 'Curl martillo',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 80),
        MuscleActivation(muscleGroupId: MuscleGroups.forearms, activationPercentage: 40),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'preacher_curl',
      name: 'Curl predicador',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 95),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'concentration_curl',
      name: 'Curl de concentración',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.biceps, activationPercentage: 95),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'tricep_pushdown',
      name: 'Extensión de tríceps en polea',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 90),
      ],
      category: 'isolation',
      availableHandles: ['Cuerda', 'Barra', 'Barra en V'],
    ),
    Exercise(
      id: 'skull_crushers',
      name: 'Extensión de tríceps tumbado',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 90),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'overhead_tricep_extension',
      name: 'Extensión de tríceps por encima de la cabeza',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 90),
      ],
      category: 'isolation',
      availableHandles: ['Cuerda', 'Barra', 'Mancuerna'],
    ),
    Exercise(
      id: 'close_grip_bench',
      name: 'Press de banca con agarre cerrado',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.triceps, activationPercentage: 60),
        MuscleActivation(muscleGroupId: MuscleGroups.chest, activationPercentage: 40),
      ],
      category: 'compound',
    ),

    // ==================== CORE ====================
    Exercise(
      id: 'plank',
      name: 'Plancha',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.core, activationPercentage: 90),
      ],
      category: 'isolation',
      exerciseType: ExerciseType.timeBased,
    ),
    Exercise(
      id: 'crunches',
      name: 'Abdominales (crunch)',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.core, activationPercentage: 85),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'leg_raises',
      name: 'Elevación de piernas',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.core, activationPercentage: 80),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'russian_twist',
      name: 'Giros rusos',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.core, activationPercentage: 85),
      ],
      category: 'isolation',
    ),
    Exercise(
      id: 'cable_crunch',
      name: 'Crunch en polea',
      muscleActivations: [
        MuscleActivation(muscleGroupId: MuscleGroups.core, activationPercentage: 90),
      ],
      category: 'isolation',
      availableHandles: ['Cuerda', 'Barra'],
    ),
  ];

  static Exercise? getById(String id) {
    try {
      return getAll().firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<Exercise> getByMuscleGroup(String muscleGroupId) {
    return getAll()
        .where((e) => e.muscleActivations.any((m) => m.muscleGroupId == muscleGroupId))
        .toList();
  }
}
