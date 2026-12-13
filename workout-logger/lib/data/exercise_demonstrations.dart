// Curated exact exercise variants from Free Exercise DB, published under Unlicense.
// Upstream commit: f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5
class ExerciseDemonstration {
  final String title;
  final List<String> images;
  final List<String> instructions;
  const ExerciseDemonstration({
    required this.title,
    required this.images,
    required this.instructions,
  });
}

const exerciseDemonstrations = <String, ExerciseDemonstration>{
  'bench_press': ExerciseDemonstration(
    title: "Press de banca con barra y agarre medio",
    images: [
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Bench_Press_-_Medium_Grip/0.jpg",
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Bench_Press_-_Medium_Grip/1.jpg",
    ],
    instructions: [
      "Túmbate en un banco plano. Sujeta la barra con una anchura media, de modo que los antebrazos y los brazos formen un ángulo de 90 grados en el punto medio del movimiento. Saca la barra del soporte y sostenla sobre el pecho con los brazos extendidos. Esta será la posición inicial.",
      "Desde la posición inicial, inspira y baja la barra lentamente hasta que toque la zona media del pecho.",
      "Tras una breve pausa, empuja la barra hasta la posición inicial mientras espiras. Concéntrate en impulsarla con los músculos del pecho. Extiende los brazos y contrae el pecho en la parte superior del movimiento. Mantén la posición un segundo y vuelve a bajar lentamente. Consejo: la fase de descenso debería durar aproximadamente el doble que la subida.",
      "Repite el movimiento el número de veces indicado.",
      "Al terminar, vuelve a colocar la barra en el soporte.",
    ],
  ),
  'squat': ExerciseDemonstration(
    title: "Sentadilla completa con barra",
    images: [
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Full_Squat/0.jpg",
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Full_Squat/1.jpg",
    ],
    instructions: [
      "Por seguridad, realiza este ejercicio dentro de un soporte para sentadillas. Coloca la barra en el soporte a una altura ligeramente superior a tus hombros. Cuando esté cargada y a la altura adecuada, pasa por debajo y apoya la barra sobre la parte posterior de los hombros, justo por debajo del cuello.",
      "Sujeta la barra con ambas manos y sácala del soporte empujando con las piernas mientras enderezas el torso.",
      "Aléjate del soporte y coloca los pies a la anchura de los hombros, con las puntas ligeramente hacia fuera. Mantén la cabeza erguida y la espalda recta. Esta será la posición inicial.",
      "Baja lentamente flexionando las rodillas y llevando las caderas hacia atrás, sin perder la postura ni bajar la cabeza. Desciende hasta que los isquiotibiales se acerquen a los gemelos. Inspira durante esta fase.",
      "Al espirar, empuja el suelo con los talones o la parte media de los pies, estira las piernas y extiende las caderas para volver a la posición inicial.",
      "Repite el número de veces recomendado.",
    ],
  ),
  'deadlift': ExerciseDemonstration(
    title: "Peso muerto con barra",
    images: [
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Deadlift/0.jpg",
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Deadlift/1.jpg",
    ],
    instructions: [
      "Colócate delante de una barra cargada.",
      "Mantén la espalda lo más recta posible, flexiona las rodillas e inclínate para agarrar la barra en pronación, con las manos separadas a la anchura de los hombros. Esta será la posición inicial. Consejo: si te cuesta sujetarla, utiliza un agarre mixto o correas de muñeca.",
      "Sujeta la barra e inicia la subida empujando con las piernas mientras enderezas el torso y espiras. Al llegar arriba, saca el pecho y contrae la espalda llevando los omóplatos hacia atrás. Mantén una postura erguida.",
      "Vuelve a la posición inicial flexionando las rodillas e inclinando el torso hacia delante desde las caderas, siempre con la espalda recta. Cuando los discos toquen el suelo, estarás listo para la siguiente repetición.",
      "Realiza el número de repeticiones indicado en el programa.",
    ],
  ),
  'overhead_press': ExerciseDemonstration(
    title: "Press militar de pie",
    images: [
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Standing_Military_Press/0.jpg",
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Standing_Military_Press/1.jpg",
    ],
    instructions: [
      "Coloca la barra en un soporte a la altura del pecho. Tras seleccionar el peso, agárrala en pronación, con las palmas hacia delante y las manos algo más separadas que los hombros.",
      "Flexiona ligeramente las rodillas y apoya la barra sobre las clavículas. Levántala manteniéndola cerca del pecho, da un paso atrás y coloca los pies a la anchura de los hombros.",
      "Con el agarre adecuado, empuja la barra por encima de la cabeza hasta extender los brazos. Manténla ligeramente por delante de la cabeza. Esta será la posición inicial.",
      "Inspira y baja lentamente la barra hasta las clavículas.",
      "Espira y empuja la barra para volver a la posición inicial.",
      "Repite el número de veces recomendado.",
    ],
  ),
  'bicep_curl': ExerciseDemonstration(
    title: "Curl de bíceps con barra",
    images: [
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Curl/0.jpg",
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Barbell_Curl/1.jpg",
    ],
    instructions: [
      "Ponte de pie con el torso erguido y sujeta la barra con las manos a la anchura de los hombros, las palmas hacia delante y los codos pegados al torso. Esta será la posición inicial.",
      "Sin mover la parte superior de los brazos, flexiona los codos y acerca la barra mientras contraes los bíceps y espiras. Consejo: solo deben moverse los antebrazos.",
      "Continúa hasta contraer por completo los bíceps y llevar la barra a la altura de los hombros. Mantén la contracción un segundo.",
      "Inspira y baja lentamente la barra hasta la posición inicial.",
      "Repite el número de veces recomendado.",
    ],
  ),
  'push_ups': ExerciseDemonstration(
    title: "Flexiones",
    images: [
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Pushups/0.jpg",
      "https://raw.githubusercontent.com/yuhonas/free-exercise-db/f00c92c7dcf1216a928a52c3706c7ce8e2f71ed5/exercises/Pushups/1.jpg",
    ],
    instructions: [
      "Colócate boca abajo en el suelo y apoya las manos algo más separadas que la anchura de los hombros. Extiende los brazos para elevar el torso.",
      "Inspira y flexiona los codos para bajar hasta que el pecho quede cerca del suelo.",
      "Espira y empuja el suelo para volver a la posición inicial, contrayendo el pecho.",
      "Tras una breve pausa arriba, vuelve a bajar y repite el movimiento el número de veces indicado.",
    ],
  ),
};
