import 'dart:convert';
import 'package:http/http.dart' as http;

class NotificationService {
  final String baseUrl = 'http://your-django-api.com'; // Replace with your Django backend

  // Fetch notifications
  Future<List<Map<String, dynamic>>> getNotifications(String userId) async {
    final url = Uri.parse('$baseUrl/api/notifications/$userId/');
    final response = await http.get(url, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Assuming backend returns a list of notifications
      return List<Map<String, dynamic>>.from(data);
    } else {
      return [];
    }
  }

  // Push a local notification (example using flutter_local_notifications)
  // Add flutter_local_notifications dependency in pubspec.yaml
  /*
  import 'package:flutter_local_notifications/flutter_local_notifications.dart';
  
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> showNotification(String title, String body) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails('channelId', 'channelName',
            importance: Importance.max, priority: Priority.high);
    const NotificationDetails platformDetails = NotificationDetails(android: androidDetails);
    await flutterLocalNotificationsPlugin.show(0, title, body, platformDetails);
  }
  */
}
