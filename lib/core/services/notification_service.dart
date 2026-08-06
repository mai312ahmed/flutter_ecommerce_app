import 'dart:async';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../di/injection.dart';
import '../router/app_router.dart';
import '../../features/notifications/data/models/notification_model.dart';

class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final Box<NotificationModel> _box;
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  // Stream for UI to listen for new notifications
  final StreamController<NotificationModel> _notificationStreamController =
      StreamController<NotificationModel>.broadcast();
  Stream<NotificationModel> get notificationStream =>
      _notificationStreamController.stream;

  NotificationService(this._box, {required this.firestore, required this.auth});

  String? get _userId => auth.currentUser?.uid;
  CollectionReference get _notificationsCollection =>
      firestore.collection('users').doc(_userId).collection('notifications');

  Future<void> initialize() async {
    try {
      await _requestPermissions();
      await _initLocalNotifications();
      await _setupFcmListeners();

      if (_userId != null) {
        // Sync in background to not block initialization
        unawaited(syncNotifications());
      }

      _logFcmToken();
    } catch (e) {
      debugPrint('? [NotificationService] Initialization error: $e');
    }
  }

  Future<void> _requestPermissions() async {
    try {
      await _fcm
          .requestPermission(alert: true, badge: true, sound: true)
          .timeout(const Duration(seconds: 2));
    } catch (e) {
      debugPrint('FCM requestPermission timeout/error: $e');
    }
  }

  Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Initialise Android Notification Channel
    const channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
    );

    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  Future<void> _setupFcmListeners() async {
    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _handleRemoteMessage(message);
    });

    // Background interaction
    FirebaseMessaging.onMessageOpenedApp.listen(_onNotificationOpenedApp);

    // App closed interaction
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final apns = await _fcm.getAPNSToken();
        if (apns == null) return;
      }
      final initialMessage = await _fcm.getInitialMessage();
      if (initialMessage != null) {
        _onNotificationOpenedApp(initialMessage);
      }
    } catch (e) {
      debugPrint('FCM getInitialMessage error: $e');
    }
  }

  void _logFcmToken() async {
    try {
      final token = await getToken();
      if (token != null) {
        debugPrint("\n?? [FCM] TOKEN: $token\n");
      }
    } catch (e) {
      debugPrint('FCM Token log error: $e');
    }
  }

  Future<String?> getToken() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        final apnsToken = await _fcm.getAPNSToken();
        if (apnsToken == null) {
          debugPrint('APNS token not ready yet on iOS. Skipping FCM token.');
          return null;
        }
      }
      return await _fcm.getToken();
    } catch (e) {
      debugPrint('Error getting FCM token: $e');
      return null;
    }
  }

  Future<void> saveNotification(NotificationModel notification) async {
    try {
      await _box.put(notification.id, notification);

      if (_userId != null) {
        await _notificationsCollection
            .doc(notification.id)
            .set(notification.toJson());
      }
    } catch (e) {
      debugPrint('Error saving notification: $e');
    }
  }

  Future<void> syncNotifications() async {
    if (_userId == null) return;

    try {
      final snapshot = await _notificationsCollection.get();
      final remoteNotifications = snapshot.docs
          .map(
            (doc) =>
                NotificationModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();

      await _box.clear();
      for (final notification in remoteNotifications) {
        await _box.put(notification.id, notification);
      }
      debugPrint(
        '? [Notification Sync] Success: ${remoteNotifications.length} items synced.',
      );
    } catch (e) {
      debugPrint('? [Notification Sync] FAILED: $e');
    }
  }

  Future<List<NotificationModel>> getNotifications() async {
    final notifications = _box.values.toList();
    notifications.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return notifications;
  }

  Future<void> markAsRead(String id) async {
    try {
      final notification = _box.get(id);
      if (notification != null) {
        final updated = notification.copyWith(isRead: true);
        await _box.put(id, updated);

        if (_userId != null) {
          await _notificationsCollection.doc(id).update({'isRead': true});
        }
      }
    } catch (e) {
      debugPrint('Error marking as read: $e');
    }
  }

  Future<void> markAllAsRead() async {
    try {
      final notifications = _box.values.where((n) => !n.isRead).toList();
      if (notifications.isEmpty) return;

      final batch = firestore.batch();
      for (var n in notifications) {
        final updated = n.copyWith(isRead: true);
        await _box.put(n.id, updated);

        if (_userId != null) {
          batch.update(_notificationsCollection.doc(n.id), {'isRead': true});
        }
      }

      if (_userId != null) {
        await batch.commit();
      }
    } catch (e) {
      debugPrint('? [NotificationService] Error marking all as read: $e');
    }
  }

  Future<void> removeNotification(String id) async {
    try {
      await _box.delete(id);
      if (_userId != null) {
        await _notificationsCollection.doc(id).delete();
      }
    } catch (e) {
      debugPrint('Error removing notification: $e');
    }
  }

  Future<void> clearAll() async {
    try {
      await _box.clear();
      if (_userId != null) {
        final snapshot = await _notificationsCollection.get();
        final batch = firestore.batch();
        for (var doc in snapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      }
    } catch (e) {
      debugPrint('? [NotificationService] Error clearing: $e');
    }
  }

  void _handleRemoteMessage(RemoteMessage message) async {
    final notification = message.notification;
    if (notification != null) {
      final model = NotificationModel(
        id: const Uuid().v4(),
        title: notification.title ?? 'New Notification',
        body: notification.body ?? '',
        timestamp: DateTime.now(),
        data: message.data,
      );

      await saveNotification(model);
      _notificationStreamController.add(model); // ?? Push to stream

      _showLocalNotification(notification, message.data);
    }
  }

  void _showLocalNotification(
    RemoteNotification notification,
    Map<String, dynamic> data,
  ) async {
    await _localNotificationsPlugin.show(
      id: notification.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription: 'Important notifications channel.',
          importance: Importance.max,
          priority: Priority.high,
          showWhen: true,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: jsonEncode(data),
    );
  }

  void _onNotificationTapped(NotificationResponse response) {
    _navigateToNotifications();
  }

  void _onNotificationOpenedApp(RemoteMessage message) {
    _navigateToNotifications();
  }

  void _navigateToNotifications() {
    final navigator = sl<GlobalKey<NavigatorState>>().currentState;
    if (navigator == null) return;

    // Check if we can pop to Home first or if we are starting from scratch
    // If it's a cold start, we want Home to be the base
    navigator.pushNamedAndRemoveUntil(AppRouter.home, (route) => false);
    navigator.pushNamed(AppRouter.notifications);
  }

  Future<void> simulateNotification({String? title, String? body}) async {
    final model = NotificationModel(
      id: const Uuid().v4(),
      title: title ?? 'Test Notification',
      body: body ?? 'This is a simulation of a cloud notification.',
      timestamp: DateTime.now(),
    );
    await saveNotification(model);
    _notificationStreamController.add(model);
  }

  void dispose() {
    _notificationStreamController.close();
  }
}
