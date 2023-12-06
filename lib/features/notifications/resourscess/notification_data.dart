import 'package:bluster_mobile/features/notifications/resourscess/strings.dart';

class NotificationData {
  final String mainInfo;
  final String time;

  NotificationData({required this.mainInfo, required this.time});
}

//для заполнения окна временно
List<NotificationData> data = [
  NotificationData(
      mainInfo: NotificationsStrings.poll, time: NotificationsStrings.time),
  NotificationData(
      mainInfo: NotificationsStrings.subscribe,
      time: NotificationsStrings.time),
  NotificationData(
      mainInfo: NotificationsStrings.poll, time: NotificationsStrings.time),
  NotificationData(
      mainInfo: NotificationsStrings.subscribe,
      time: NotificationsStrings.time),
];
