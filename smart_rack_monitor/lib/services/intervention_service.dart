import 'api_service.dart';
import '../models/intervention_model.dart';

class InterventionService {
  static const String _endpoint = 'interventions';

  static Future<List<Intervention>> getInterventions() async {
    final data = await ApiService.get(_endpoint);
    return (data as List).map((json) => Intervention.fromJson(json)).toList();
  }

  static Future<void> addIntervention(Intervention intervention) async {
    await ApiService.post(_endpoint, intervention.toJson());
  }

  static Future<void> updateStatus(String id, String newStatus) async {
    await ApiService.patch('$_endpoint/$id', {'status': newStatus});
  }

  static Future<void> deleteIntervention(String id) async {
    await ApiService.delete('$_endpoint/$id');
  }
}
