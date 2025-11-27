class BasicoQuestion {
  final int id;
  final String text;
  final List<BasicoOption> options;
  bool isLocked;
  BasicoOption? selectedWiidgetOption;
  BasicoOption correctAnswer;

  BasicoQuestion({
    required this.text,
    required this.options,
    this.isLocked = false,
    this.selectedWiidgetOption,
    required this.id,
    required this.correctAnswer,
  });

  BasicoQuestion copyWith() {
    return BasicoQuestion(
      id: id,
      text: text,
      options: options
          .map((option) =>
              BasicoOption(text: option.text, isCorrect: option.isCorrect))
          .toList(),
      isLocked: isLocked,
      selectedWiidgetOption: selectedWiidgetOption,
      correctAnswer: correctAnswer,
    );
  }
}

class BasicoOption {
  final String? text;
  final bool? isCorrect;

  const BasicoOption({
    this.text,
    this.isCorrect,
  });
}

final basicoQuestionsList = [
  BasicoQuestion(
    text: "¿Qué tipo de empresa es la Comisión Federal de Electricidad (CFE)?",
    options: [
      const BasicoOption(text: "Empresa privada", isCorrect: false),
      const BasicoOption(text: "Empresa productiva del Estado", isCorrect: true),
      const BasicoOption(text: "Empresa de capital mixto", isCorrect: false),
      const BasicoOption(text: "Caritativa", isCorrect: false),
    ],
    id: 0,
    correctAnswer: const BasicoOption(text: "Empresa productiva del Estado", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuál es el objetivo principal de la CFE?",
    options: [
      const BasicoOption(text: "Distribuir petróleo en México", isCorrect: false),
      const BasicoOption(text: "Proveer energía", isCorrect: true),
      const BasicoOption(text: "Regular el precio de la electricidad", isCorrect: false),
      const BasicoOption(text: "Construir centrales hidroeléctricas", isCorrect: false),
    ],
    id: 1,
    correctAnswer: const BasicoOption(text: "Proveer energía", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuántas divisiones territoriales de distribución tiene la CFE?",
    options: [
      const BasicoOption(text: "12", isCorrect: false),
      const BasicoOption(text: "16", isCorrect: true),
      const BasicoOption(text: "20", isCorrect: false),
      const BasicoOption(text: "8", isCorrect: false),
    ],
    id: 2,
    correctAnswer: const BasicoOption(text: "16", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuál es el porcentaje de electrificación en México según la CFE?",
    options: [
      const BasicoOption(text: "95%", isCorrect: false),
      const BasicoOption(text: "98.95%", isCorrect: true),
      const BasicoOption(text: "90%", isCorrect: false),
      const BasicoOption(text: "99.9%", isCorrect: false),
    ],
    id: 3,
    correctAnswer: const BasicoOption(text: "98.95%", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuántos clientes tenía la CFE en 2022?",
    options: [
      const BasicoOption(text: "30 millones", isCorrect: false),
      const BasicoOption(text: "46 millones", isCorrect: true),
      const BasicoOption(text: "50 millones", isCorrect: false),
      const BasicoOption(text: "40 millones", isCorrect: false),
    ],
    id: 4,
    correctAnswer: const BasicoOption(text: "46 millones", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuál de las siguientes tecnologías NO forma parte del parque de generación de la CFE?",
    options: [
      const BasicoOption(text: "Nuclear", isCorrect: false),
      const BasicoOption(text: "Eólica", isCorrect: false),
      const BasicoOption(text: "Maremotriz", isCorrect: true),
      const BasicoOption(text: "Geotérmica", isCorrect: false),
    ],
    id: 5,
    correctAnswer: const BasicoOption(text: "Maremotriz", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cómo se llama la central nuclear operada por la CFE?",
    options: [
      const BasicoOption(text: "Laguna Verde", isCorrect: true),
      const BasicoOption(text: "Temascal", isCorrect: false),
      const BasicoOption(text: "La Venta", isCorrect: false),
      const BasicoOption(text: "Chicoasén", isCorrect: false),
    ],
    id: 6,
    correctAnswer: const BasicoOption(text: "Laguna Verde", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuántas centrales de generación tiene la CFE?",
    options: [
      const BasicoOption(text: "120", isCorrect: false),
      const BasicoOption(text: "158", isCorrect: true),
      const BasicoOption(text: "200", isCorrect: false),
      const BasicoOption(text: "140", isCorrect: false),
    ],
    id: 7,
    correctAnswer: const BasicoOption(text: "158", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Qué porcentaje de la energía limpia total fue generada por la CFE en 2021?",
    options: [
      const BasicoOption(text: "38.23%", isCorrect: false),
      const BasicoOption(text: "55.36%", isCorrect: true),
      const BasicoOption(text: "42.10%", isCorrect: false),
      const BasicoOption(text: "60.50%", isCorrect: false),
    ],
    id: 8,
    correctAnswer: const BasicoOption(text: "55.36%", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuál es la longitud total de la red de transmisión de la CFE?",
    options: [
      const BasicoOption(text: "110,347.18 km", isCorrect: true),
      const BasicoOption(text: "200,000 km", isCorrect: false),
      const BasicoOption(text: "50,000 km", isCorrect: false),
      const BasicoOption(text: "90,500 km", isCorrect: false),
    ],
    id: 9,
    correctAnswer: const BasicoOption(text: "110,347.18 km", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuántas subestaciones de potencia tiene la CFE?",
    options: [
      const BasicoOption(text: "3,000", isCorrect: false),
      const BasicoOption(text: "1,500", isCorrect: false),
      const BasicoOption(text: "2,275", isCorrect: true),
      const BasicoOption(text: "1,000", isCorrect: false),
    ],
    id: 10,
    correctAnswer: const BasicoOption(text: "2,275", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuántos kilómetros de fibra óptica tiene la CFE en la Red Nacional de Comunicaciones?",
    options: [
      const BasicoOption(text: "50,808 km", isCorrect: true),
      const BasicoOption(text: "100,000 km", isCorrect: false),
      const BasicoOption(text: "75,000 km", isCorrect: false),
      const BasicoOption(text: "30,000 km", isCorrect: false),
    ],
    id: 11,
    correctAnswer: const BasicoOption(text: "50,808 km", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿Cuántos centros de atención a clientes tiene la CFE?",
    options: [
      const BasicoOption(text: "500", isCorrect: false),
      const BasicoOption(text: "1,269", isCorrect: true),
      const BasicoOption(text: "2,000", isCorrect: false),
      const BasicoOption(text: "750", isCorrect: false),
    ],
    id: 12,
    correctAnswer: const BasicoOption(text: "1,269", isCorrect: true),
  ),
  BasicoQuestion(
    text: "¿En qué año entró en vigor la Ley de la Electricidad que le otorgó autonomía a la CFE?",
    options: [
      const BasicoOption(text: "2010", isCorrect: false),
      const BasicoOption(text: "2018", isCorrect: true),
      const BasicoOption(text: "2020", isCorrect: false),
      const BasicoOption(text: "2015", isCorrect: false),
    ],
    id: 13,
    correctAnswer: const BasicoOption(text: "2018", isCorrect: true),
  ),
];
