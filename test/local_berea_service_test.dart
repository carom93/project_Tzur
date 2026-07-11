import 'package:flutter_test/flutter_test.dart';
import 'package:tzur_mobile/src/features/study/data/local_berea_service.dart';
import 'package:tzur_mobile/src/features/study/domain/study_response.dart';

void main() {
  group('LocalBereaService', () {
    final service = LocalBereaService();

    test('rechaza preguntas vacías', () async {
      expect(
        () => service.ask('   '),
        throwsA(isA<FormatException>()),
      );
    });

    test('responde sobre Tzur con alta confianza', () async {
      final response = await service.ask('¿Qué significa Tzur?');

      expect(response.title, contains('Roca'));
      expect(response.confidence, ConfidenceLevel.high);
      expect(response.evidence, isNotEmpty);
    });
  });
}
