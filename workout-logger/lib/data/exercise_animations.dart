import '../models/models.dart';

enum ExerciseMovement {
  benchPress,
  fly,
  pushUp,
  dip,
  pullDown,
  pullUp,
  row,
  deadlift,
  facePull,
  shoulderPress,
  lateralRaise,
  frontRaise,
  rearFly,
  shrug,
  squat,
  legPress,
  legExtension,
  legCurl,
  lunge,
  hipThrust,
  calfRaise,
  curl,
  pushDown,
  skullCrusher,
  tricepsExtension,
  plank,
  crunch,
  legRaise,
  twist,
  cableCrunch,
}

enum ExerciseEquipment { none, barbell, dumbbell, cable, machine }

/// Authored movement diagrams for exact catalogue IDs. No name-based guesses
/// are made for custom or downloaded exercises.
class ExerciseAnimation {
  const ExerciseAnimation(
    this.movement,
    this.firstCue,
    this.secondCue, {
    this.equipment = ExerciseEquipment.none,
    this.incline = false,
    this.seated = false,
    this.hinge = false,
    this.supported = false,
  });

  final ExerciseMovement movement;
  final ExerciseEquipment equipment;
  final String firstCue;
  final String secondCue;
  final bool incline;
  final bool seated;
  final bool hinge;
  final bool supported;
  bool get isHold => movement == ExerciseMovement.plank;

  static ExerciseAnimation? forExercise(Exercise exercise) =>
      exercise.isCustom ? null : exerciseAnimations[exercise.id];
}

const exerciseAnimations = <String, ExerciseAnimation>{
  'bench_press': ExerciseAnimation(
    ExerciseMovement.benchPress,
    'Empuja la barra por encima del pecho',
    'Baja hacia el pecho',
    equipment: ExerciseEquipment.barbell,
  ),
  'incline_bench_press': ExerciseAnimation(
    ExerciseMovement.benchPress,
    'Empuja por encima de la parte superior del pecho',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.barbell,
    incline: true,
  ),
  'dumbbell_bench_press': ExerciseAnimation(
    ExerciseMovement.benchPress,
    'Empuja las mancuernas hacia arriba',
    'Baja junto al pecho',
    equipment: ExerciseEquipment.dumbbell,
  ),
  'incline_dumbbell_press': ExerciseAnimation(
    ExerciseMovement.benchPress,
    'Empuja las mancuernas hacia arriba',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
    incline: true,
  ),
  'cable_fly': ExerciseAnimation(
    ExerciseMovement.fly,
    'Junta las manos',
    'Abre los brazos de forma controlada',
    equipment: ExerciseEquipment.cable,
  ),
  'pec_deck': ExerciseAnimation(
    ExerciseMovement.fly,
    'Junta los apoyos',
    'Vuelve de forma controlada',
    equipment: ExerciseEquipment.machine,
    seated: true,
  ),
  'push_ups': ExerciseAnimation(
    ExerciseMovement.pushUp,
    'Baja el pecho hacia el suelo',
    'Empuja el suelo para volver arriba',
  ),
  'dips': ExerciseAnimation(
    ExerciseMovement.dip,
    'Baja entre las barras',
    'Empuja para volver arriba',
  ),
  'lat_pulldown': ExerciseAnimation(
    ExerciseMovement.pullDown,
    'Tira hacia la parte superior del pecho',
    'Devuelve la barra por encima de la cabeza',
    equipment: ExerciseEquipment.cable,
    seated: true,
  ),
  'pull_ups': ExerciseAnimation(
    ExerciseMovement.pullUp,
    'Eleva el cuerpo hacia la barra',
    'Baja de forma controlada',
  ),
  'chin_ups': ExerciseAnimation(
    ExerciseMovement.pullUp,
    'Tira hacia arriba con las palmas hacia ti',
    'Baja de forma controlada',
  ),
  'barbell_row': ExerciseAnimation(
    ExerciseMovement.row,
    'Tira hacia las costillas inferiores',
    'Estira los brazos de forma controlada',
    equipment: ExerciseEquipment.barbell,
    hinge: true,
  ),
  'dumbbell_row': ExerciseAnimation(
    ExerciseMovement.row,
    'Lleva la mancuerna hacia la cadera',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
    hinge: true,
    supported: true,
  ),
  'seated_cable_row': ExerciseAnimation(
    ExerciseMovement.row,
    'Lleva el agarre hacia el torso',
    'Extiende los brazos hacia delante de forma controlada',
    equipment: ExerciseEquipment.cable,
    seated: true,
  ),
  't_bar_row': ExerciseAnimation(
    ExerciseMovement.row,
    'Lleva el agarre hacia el torso',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.barbell,
    hinge: true,
    supported: true,
  ),
  'deadlift': ExerciseAnimation(
    ExerciseMovement.deadlift,
    'Ponte de pie extendiendo las caderas y las rodillas',
    'Baja la barra cerca de las piernas',
    equipment: ExerciseEquipment.barbell,
  ),
  'face_pull': ExerciseAnimation(
    ExerciseMovement.facePull,
    'Tira de la cuerda hacia la cara',
    'Estira los brazos de forma controlada',
    equipment: ExerciseEquipment.cable,
  ),
  'overhead_press': ExerciseAnimation(
    ExerciseMovement.shoulderPress,
    'Empuja la barra por encima de la cabeza',
    'Baja hacia los hombros',
    equipment: ExerciseEquipment.barbell,
  ),
  'dumbbell_shoulder_press': ExerciseAnimation(
    ExerciseMovement.shoulderPress,
    'Empuja las mancuernas por encima de la cabeza',
    'Baja hacia los hombros',
    equipment: ExerciseEquipment.dumbbell,
    seated: true,
  ),
  'lateral_raise': ExerciseAnimation(
    ExerciseMovement.lateralRaise,
    'Eleva los brazos hacia los lados',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
  ),
  'front_raise': ExerciseAnimation(
    ExerciseMovement.frontRaise,
    'Eleva los brazos al frente',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
  ),
  'rear_delt_fly': ExerciseAnimation(
    ExerciseMovement.rearFly,
    'Abre los brazos hacia los lados',
    'Vuelve de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
    hinge: true,
  ),
  'shrugs': ExerciseAnimation(
    ExerciseMovement.shrug,
    'Eleva los hombros',
    'Baja los hombros',
    equipment: ExerciseEquipment.dumbbell,
  ),
  'squat': ExerciseAnimation(
    ExerciseMovement.squat,
    'Desciende flexionando las caderas',
    'Empuja con los pies para ponerte de pie',
    equipment: ExerciseEquipment.barbell,
  ),
  'leg_press': ExerciseAnimation(
    ExerciseMovement.legPress,
    'Empuja la plataforma',
    'Flexiona las rodillas de forma controlada',
    equipment: ExerciseEquipment.machine,
    seated: true,
  ),
  'leg_extension': ExerciseAnimation(
    ExerciseMovement.legExtension,
    'Estira las rodillas',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.machine,
    seated: true,
  ),
  'leg_curl': ExerciseAnimation(
    ExerciseMovement.legCurl,
    'Flexiona las rodillas',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.machine,
  ),
  'romanian_deadlift': ExerciseAnimation(
    ExerciseMovement.deadlift,
    'Lleva las caderas hacia delante para ponerte de pie',
    'Lleva las caderas hacia atrás con las rodillas ligeramente flexionadas',
    equipment: ExerciseEquipment.barbell,
    hinge: true,
  ),
  'lunges': ExerciseAnimation(
    ExerciseMovement.lunge,
    'Desciende en posición de zancada',
    'Empuja con el pie delantero para subir',
    equipment: ExerciseEquipment.dumbbell,
  ),
  'hip_thrust': ExerciseAnimation(
    ExerciseMovement.hipThrust,
    'Eleva las caderas',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.barbell,
    supported: true,
  ),
  'calf_raise': ExerciseAnimation(
    ExerciseMovement.calfRaise,
    'Ponte de puntillas',
    'Baja los talones',
    equipment: ExerciseEquipment.machine,
  ),
  'bicep_curl': ExerciseAnimation(
    ExerciseMovement.curl,
    'Flexiona los codos sin mover los brazos',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.barbell,
  ),
  'hammer_curl': ExerciseAnimation(
    ExerciseMovement.curl,
    'Flexiona los codos con las palmas hacia dentro',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
  ),
  'preacher_curl': ExerciseAnimation(
    ExerciseMovement.curl,
    'Flexiona los codos con los brazos apoyados en el soporte',
    'Extiende de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
    seated: true,
    supported: true,
  ),
  'concentration_curl': ExerciseAnimation(
    ExerciseMovement.curl,
    'Flexiona el codo apoyándolo contra el muslo',
    'Baja de forma controlada',
    equipment: ExerciseEquipment.dumbbell,
    seated: true,
    hinge: true,
  ),
  'tricep_pushdown': ExerciseAnimation(
    ExerciseMovement.pushDown,
    'Extiende los codos hacia abajo',
    'Vuelve sin mover la parte superior de los brazos',
    equipment: ExerciseEquipment.cable,
  ),
  'skull_crushers': ExerciseAnimation(
    ExerciseMovement.skullCrusher,
    'Extiende los codos por encima del pecho',
    'Flexiona los codos de forma controlada',
    equipment: ExerciseEquipment.barbell,
  ),
  'overhead_tricep_extension': ExerciseAnimation(
    ExerciseMovement.tricepsExtension,
    'Extiende los codos por encima de la cabeza',
    'Baja por detrás de la cabeza',
    equipment: ExerciseEquipment.dumbbell,
  ),
  'close_grip_bench': ExerciseAnimation(
    ExerciseMovement.benchPress,
    'Empuja con un agarre cerrado',
    'Baja hacia el pecho',
    equipment: ExerciseEquipment.barbell,
  ),
  'plank': ExerciseAnimation(
    ExerciseMovement.plank,
    'Mantén el cuerpo alineado desde la cabeza hasta los talones',
    'Respira con normalidad y mantén las caderas niveladas',
  ),
  'crunches': ExerciseAnimation(
    ExerciseMovement.crunch,
    'Eleva los hombros del suelo',
    'Baja de forma controlada',
  ),
  'leg_raises': ExerciseAnimation(
    ExerciseMovement.legRaise,
    'Eleva las piernas',
    'Baja de forma controlada',
  ),
  'russian_twist': ExerciseAnimation(
    ExerciseMovement.twist,
    'Gira el torso hacia un lado',
    'Gira hacia el otro lado',
  ),
  'cable_crunch': ExerciseAnimation(
    ExerciseMovement.cableCrunch,
    'Acerca las costillas a las caderas',
    'Vuelve de forma controlada',
    equipment: ExerciseEquipment.cable,
  ),
};
