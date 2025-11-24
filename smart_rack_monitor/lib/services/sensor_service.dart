import 'dart:convert';
import '../models/sensor_model.dart';
import '../models/alert_model.dart';
import '../models/equipment_model.dart';
import '../models/intervention_model.dart';
import 'api_service.dart';

class SensorService {
  // الحصول على بيانات المستشعرات
  static Future<SensorData?> getSensorData(String token) async {
    try {
      final response = await ApiService.get('sensors/data', token: token);
      return SensorData.fromJson(response);
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(
          'Erreur lors de la récupération des données des capteurs');
    }
  }

  // الحصول على التنبيهات
  static Future<List<Alert>> getAlerts(String token, {String? status}) async {
    try {
      String endpoint = 'alerts';
      if (status != null) {
        endpoint += '?status=$status';
      }

      final response = await ApiService.get(endpoint, token: token);
      final List<dynamic> data = response['alerts'] ?? [];

      return data.map((alert) => Alert.fromJson(alert)).toList();
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Erreur lors de la récupération des alertes');
    }
  }

  // الحصول على المعدات
  static Future<List<Equipment>> getEquipment(String token) async {
    try {
      final response = await ApiService.get('equipment', token: token);
      final List<dynamic> data = response['equipment'] ?? [];

      return data.map((equip) => Equipment.fromJson(equip)).toList();
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Erreur lors de la récupération des équipements');
    }
  }

  // حل التنبيه
  static Future<bool> resolveAlert(String alertId, String token) async {
    try {
      await ApiService.put('alerts/$alertId/resolve', {}, token: token);
      return true;
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Erreur lors de la résolution de l\'alerte');
    }
  }

  // بيانات تجريبية للاختبار
  static Map<String, dynamic> getMockSensorData() {
    return {
      'temperature': 24.5,
      'humidity': 45.0,
      'vibration': 0.8,
      'distance': 1.5,
      'voltage': 230.0,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  static List<Map<String, dynamic>> getMockAlerts() {
    return [
      {
        '_id': '1',
        'title': 'Température baie 14 anormale',
        'description': 'La température dépasse le seuil critique',
        'equipment': 'Serveur SIN-V5002',
        'severity': 'critical',
        'timestamp':
            DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
        'isResolved': false,
      },
      {
        '_id': '2',
        'title': 'Charge CPU élevée',
        'description': 'La charge CPU dépasse 90%',
        'equipment': 'Serveur SIN-AIP705',
        'severity': 'warning',
        'timestamp':
            DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
        'isResolved': false,
      },
    ];
  }

  static List<Map<String, dynamic>> getMockEquipment() {
    return [
      {
        '_id': '1',
        'name': 'Rack A-01',
        'type': 'Rack',
        'status': 'normal',
        'location': 'Baie 14',
        'temperature': 24.0,
        'vibration': 0.8,
        'lastMaintenance':
            DateTime.now().subtract(const Duration(days: 30)).toIso8601String(),
      },
      {
        '_id': '2',
        'name': 'Serveur WEB-03',
        'type': 'Serveur',
        'status': 'warning',
        'location': 'Baie 15',
        'temperature': 39.0,
        'vibration': 1.2,
        'lastMaintenance':
            DateTime.now().subtract(const Duration(days: 15)).toIso8601String(),
      },
    ];
  }
}
