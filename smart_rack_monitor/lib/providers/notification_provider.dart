import 'package:flutter/material.dart';
import '../services/notification_service.dart';

class NotificationProvider with ChangeNotifier {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _sensorAlerts = true;
  Map<String, dynamic> _notificationSettings = {};
  List<dynamic> _notificationHistory = [];
  bool _isLoading = false;

  // Getters
  bool get pushNotifications => _pushNotifications;
  bool get emailNotifications => _emailNotifications;
  bool get sensorAlerts => _sensorAlerts;
  Map<String, dynamic> get notificationSettings => _notificationSettings;
  List<dynamic> get notificationHistory => _notificationHistory;
  bool get isLoading => _isLoading;

  // تحميل إعدادات الإشعارات
  Future<void> loadNotificationSettings(String token) async {
    _isLoading = true;
    notifyListeners();

    try {
      final settings = await NotificationService.getNotificationSettings(token);
      _notificationSettings = settings;

      _pushNotifications = settings['pushNotifications'] ?? true;
      _emailNotifications = settings['emailNotifications'] ?? false;
      _sensorAlerts = settings['sensorAlerts'] ?? true;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // تحديث إعدادات الإشعارات
  Future<void> updateNotificationSettings(String token) async {
    _isLoading = true;
    notifyListeners();

    try {
      final settings = {
        'pushNotifications': _pushNotifications,
        'emailNotifications': _emailNotifications,
        'sensorAlerts': _sensorAlerts,
      };

      await NotificationService.updateNotificationSettings(token, settings);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // تحميل سجل الإشعارات
  Future<void> loadNotificationHistory(String token,
      {int page = 1, int limit = 20}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final history = await NotificationService.getNotificationHistory(
        token,
        page: page,
        limit: limit,
      );
      _notificationHistory = history;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // إرسال إشعار اختبار
  Future<void> sendTestNotification(String token, String type) async {
    _isLoading = true;
    notifyListeners();

    try {
      await NotificationService.sendTestNotification(token, type);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // تحديث الإعدادات المحلية
  void setPushNotifications(bool value) {
    _pushNotifications = value;
    notifyListeners();
  }

  void setEmailNotifications(bool value) {
    _emailNotifications = value;
    notifyListeners();
  }

  void setSensorAlerts(bool value) {
    _sensorAlerts = value;
    notifyListeners();
  }

  //标记 الإشعار كمقروء
  Future<void> markNotificationAsRead(
      String token, String notificationId) async {
    try {
      await NotificationService.markAsRead(token, notificationId);

      // تحديث القائمة محلياً
      final index = _notificationHistory.indexWhere(
        (notification) => notification['_id'] == notificationId,
      );

      if (index != -1) {
        _notificationHistory[index]['read'] = true;
        notifyListeners();
      }
    } catch (e) {
      rethrow;
    }
  }

  // حذف الإشعار
  Future<void> deleteNotification(String token, String notificationId) async {
    try {
      await NotificationService.deleteNotification(token, notificationId);

      // تحديث القائمة محلياً
      _notificationHistory.removeWhere(
        (notification) => notification['_id'] == notificationId,
      );
      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
}
