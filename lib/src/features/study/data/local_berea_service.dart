import '../domain/berea_service.dart';
import '../domain/study_response.dart';

class LocalBereaService implements BereaService {
  @override
  Future<StudyResponse> ask(String question) async {
    final normalized = _normalize(question);

    if (normalized.isEmpty) {
      throw const FormatException('Escribe una pregunta para comenzar.');
    }

    await Future<void>.delayed(const Duration(milliseconds: 650));

    if (_containsAny(normalized, const ['tzur', 'roca'])) {
      return const StudyResponse(
        title: 'Cristo, nuestra Roca',
        answer:
            'Tzur es una palabra hebrea asociada con una roca firme, refugio y seguridad. '
            'En la revelación bíblica, la imagen de la roca señala la fidelidad de Dios; '
            'el Nuevo Testamento identifica a Cristo como la Roca que sostiene a su pueblo.',
        evidence: [
          'Deuteronomio 32:4 — Dios es llamado la Roca.',
          'Salmo 18:2 — El Señor es roca, fortaleza y libertador.',
          '1 Corintios 10:4 — Pablo declara que la Roca era Cristo.',
        ],
        context:
            'En el mundo bíblico, una roca maciza representaba estabilidad, protección y un lugar seguro. '
            'No se trataba de una piedra pequeña, sino de un fundamento firme.',
        declaration:
            'No vivo intentando convertirme en alguien seguro: Cristo es mi fundamento. '
            'Mi identidad y mi descanso permanecen en su obra terminada.',
        confidence: ConfidenceLevel.high,
      );
    }

    if (_containsAny(
      normalized,
      const ['melquisedec', 'melquizedec', 'melchizedek'],
    )) {
      return const StudyResponse(
        title: 'Melquisedec',
        answer:
            'Melquisedec aparece como rey de Salem y sacerdote del Dios Altísimo. '
            'Hebreos utiliza su figura para mostrar la superioridad y permanencia del sacerdocio de Cristo.',
        evidence: [
          'Génesis 14:18–20 — Melquisedec bendice a Abram.',
          'Salmo 110:4 — Se anuncia un sacerdote para siempre según su orden.',
          'Hebreos 7 — Su figura se relaciona con el sacerdocio de Cristo.',
        ],
        context:
            'Génesis ofrece pocos datos biográficos sobre Melquisedec. '
            'Hebreos no centra su argumento en especular sobre su identidad, sino en mostrar la grandeza del sacerdocio de Jesús.',
        declaration:
            'Cristo es mi Sumo Sacerdote perfecto y eterno. '
            'Su obra no necesita repetirse y su intercesión no termina.',
        confidence: ConfidenceLevel.high,
      );
    }

    return StudyResponse(
      title: 'Tema todavía no conectado',
      answer:
          'Recibí tu pregunta: “${question.trim()}”. '
          'Esta versión local solo tiene dos estudios cargados por ahora: Tzur y Melquisedec. '
          'Todavía no está conectada a una base bíblica completa ni a una inteligencia artificial externa.',
      evidence: const [
        'La consulta fue recibida correctamente.',
        'El tema no coincide con los estudios locales disponibles.',
        'La aplicación necesita conectarse a un backend para responder preguntas abiertas.',
      ],
      context:
          'La pantalla ya funciona, pero el conocimiento de esta versión es deliberadamente pequeño. '
          'El próximo paso es sustituir estas respuestas locales por una API real.',
      declaration:
          'TZUR seguirá creciendo sin perder su fundamento: Cristo es el centro y la Escritura guía el estudio.',
      confidence: ConfidenceLevel.moderate,
    );
  }

  bool _containsAny(String text, List<String> options) {
    return options.any(text.contains);
  }

  String _normalize(String value) {
    final lower = value.trim().toLowerCase();
    const replacements = <String, String>{
      'á': 'a',
      'é': 'e',
      'í': 'i',
      'ó': 'o',
      'ú': 'u',
      'ü': 'u',
      'ñ': 'n',
    };

    return lower.split('').map((character) {
      return replacements[character] ?? character;
    }).join();
  }
}
