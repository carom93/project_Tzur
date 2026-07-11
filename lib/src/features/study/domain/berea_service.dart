import 'study_response.dart';

abstract interface class BereaService {
  Future<StudyResponse> ask(String question);
}
