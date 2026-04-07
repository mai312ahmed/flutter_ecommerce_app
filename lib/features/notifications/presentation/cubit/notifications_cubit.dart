import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/cubit/base_cubit.dart';
import '../../data/models/notification_model.dart';
import '../../../../core/services/notification_service.dart';

part 'notifications_state.dart';

@injectable
class NotificationsCubit extends BaseCubit<NotificationsState> {
  final NotificationService _notificationService;
  StreamSubscription? _notificationSubscription;

  NotificationsCubit(this._notificationService)
    : super(const NotificationsState()) {
    _initStream();
  }

  void _initStream() {
    _notificationSubscription = _notificationService.notificationStream.listen((
      _,
    ) {
      loadNotifications(); 
    });
  }

  Future<void> loadNotifications() async {
    if (state.status != NotificationsStatus.loaded) {
      safeEmit(state.copyWith(status: NotificationsStatus.loading));
    }

    try {
      final notifications = await _notificationService.getNotifications();
      safeEmit(state.copyWith(
        status: NotificationsStatus.loaded,
        notifications: notifications,
      ));
    } catch (e) {
      safeEmit(state.copyWith(
        status: NotificationsStatus.failure,
        errorMessage: "notifications.load_error",
      ));
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await _notificationService.markAsRead(id);
      await loadNotifications();
    } catch (e) {
      debugPrint('markAsRead error: $e');
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _notificationService.markAllAsRead();
      await loadNotifications();
    } catch (e) {
      debugPrint('markAllAsRead error: $e');
    }
  }

  Future<void> deleteNotification(String id) async {
    try {
      await _notificationService.removeNotification(id);
      await loadNotifications();
    } catch (e) {
      debugPrint('deleteNotification error: $e');
    }
  }

  Future<void> clearAll() async {
    try {
      await _notificationService.clearAll();
      safeEmit(state.copyWith(
        status: NotificationsStatus.loaded,
        notifications: [],
      ));
    } catch (e) {
      debugPrint('clearAll error: $e');
    }
  }


  @override
  Future<void> close() {
    _notificationSubscription?.cancel();
    return super.close();
  }
}
