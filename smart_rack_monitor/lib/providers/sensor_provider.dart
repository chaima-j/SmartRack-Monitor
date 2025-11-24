import 'package:flutter/material.dart';
import '../models/sensor_model.dart';
import '../models/alert_model.dart';
import '../models/equipment_model.dart';
import '../services/sensor_service.dart';

class SensorProvider with ChangeNotifier {
  SensorData? _sensorData;
  List<Alert> _alerts = [];
  List<Equipment> _equipment = [];
  bool _isLoading = false;

  SensorData? get sensorData => _sensorData;
  List<Alert> get alerts => _alerts;
  List<Equipment> get equipment => _equipment;
  bool get isLoading => _isLoading;

  Future<void> fetchSensorData(String token) async {
    _isLoading = true;
    notifyListeners();

    try {
      // استخدام بيانات تجريبية مؤقتاً
      final mockData = SensorService.getMockSensorData();
      _sensorData = SensorData.fromJson(mockData);
    } catch (e) {
      print('Error fetching sensor data: $e');
      // استخدام بيانات تجريبية في حالة الخطأ
      final mockData = SensorService.getMockSensorData();
      _sensorData = SensorData.fromJson(mockData);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchAlerts(String token) async {
    _isLoading = true;
    notifyListeners();

    try {
      // استخدام بيانات تجريبية مؤقتاً
      final mockAlerts = SensorService.getMockAlerts();
      _alerts = mockAlerts.map((alert) => Alert.fromJson(alert)).toList();
    } catch (e) {
      print('Error fetching alerts: $e');
      // استخدام بيانات تجريبية في حالة الخطأ
      final mockAlerts = SensorService.getMockAlerts();
      _alerts = mockAlerts.map((alert) => Alert.fromJson(alert)).toList();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchEquipment(String token) async {
    _isLoading = true;
    notifyListeners();

    try {
      // استخدام بيانات تجريبية مؤقتاً
      final mockEquipment = SensorService.getMockEquipment();
      _equipment =
          mockEquipment.map((equip) => Equipment.fromJson(equip)).toList();
    } catch (e) {
      print('Error fetching equipment: $e');
      // استخدام بيانات تجريبية في حالة الخطأ
      final mockEquipment = SensorService.getMockEquipment();
      _equipment =
          mockEquipment.map((equip) => Equipment.fromJson(equip)).toList();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> resolveAlert(String alertId, String token) async {
    try {
      // محاكاة حل التنبيه
      _alerts.removeWhere((alert) => alert.id == alertId);
      notifyListeners();
    } catch (e) {
      print('Error resolving alert: $e');
      rethrow;
    }
  }

  void addTestData() {
    // بيانات تجريبية للاختبار
    _sensorData = SensorData.fromJson(SensorService.getMockSensorData());

    _alerts = SensorService.getMockAlerts()
        .map((alert) => Alert.fromJson(alert))
        .toList();

    _equipment = SensorService.getMockEquipment()
        .map((equip) => Equipment.fromJson(equip))
        .toList();

    notifyListeners();
  }
}
