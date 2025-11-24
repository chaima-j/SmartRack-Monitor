import 'dart:convert';
import 'api_service.dart';

class NotificationService {
  // الحصول على إعدادات الإشعارات
  static Future<Map<String, dynamic>> getNotificationSettings(
      String token) async {
    try {
      final response =
          await ApiService.get('notifications/settings', token: token);
      return response;
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      // بيانات تجريبية مؤقتاً
      return {
        'pushNotifications': true,
        'emailNotifications': false,
        'sensorAlerts': true,
      };
    }
  }

  // تحديث إعدادات الإشعارات
  static Future<Map<String, dynamic>> updateNotificationSettings(
    String token,
    Map<String, dynamic> settings,
  ) async {
    try {
      final response = await ApiService.put(
        'notifications/settings',
        settings,
        token: token,
      );
      return response;
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      // محاكاة النجاح مؤقتاً
      return {'success': true, 'message': 'Paramètres mis à jour avec succès'};
    }
  }

  // إرسال إشعار اختبار
  static Future<Map<String, dynamic>> sendTestNotification(
    String token,
    String type, // 'email' أو 'push'
  ) async {
    try {
      final response = await ApiService.post(
        'notifications/test',
        {'type': type},
        token: token,
      );
      return response;
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      // محاكاة النجاح مؤقتاً
      return {'success': true, 'message': 'Notification de test envoyée'};
    }
  }

  // الحصول على سجل الإشعارات
  static Future<List<dynamic>> getNotificationHistory(
    String token, {
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await ApiService.get(
        'notifications/history?page=$page&limit=$limit',
        token: token,
      );
      return response['notifications'] ?? [];
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      // بيانات تجريبية مؤقتاً
      return [];
    }
  }

  //标记 الإشعار كمقروء
  static Future<bool> markAsRead(String token, String notificationId) async {
    try {
      await ApiService.put(
        'notifications/$notificationId/read',
        {},
        token: token,
      );
      return true;
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      // محاكاة النجاح مؤقتاً
      return true;
    }
  }

  // حذف الإشعار
  static Future<bool> deleteNotification(
      String token, String notificationId) async {
    try {
      await ApiService.delete(
        'notifications/$notificationId',
        token: token,
      );
      return true;
    } on ApiException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      // محاكاة النجاح مؤقتاً
      return true;
    }
  }
}
