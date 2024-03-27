
String formatDateTimeAgo(DateTime? dateTime) {
  try{
    final now = DateTime.now();
    final difference = now.difference(dateTime!);

    if (difference.inSeconds < 60) {
      int seconds = difference.inSeconds;
      return '${_pluralize(seconds, 'секунд', 'секунду', 'секунды')} назад';
    } else if (difference.inMinutes < 60) {
      int minutes = difference.inMinutes;
      return '${_pluralize(minutes, 'минут', 'минуту', 'минуты')} назад';
    } else if (difference.inHours < 24) {
      int hours = difference.inHours;
      return '${_pluralize(hours, 'часов', 'час', 'часа')} назад';
    } else {
      int days = difference.inDays;
      return '${_pluralize(days, 'дней', 'день', 'дня')} назад';
    }
  } catch(e){
    return "Unknown";
  }
}

String _pluralize(int count, String plural, String singular, String dual) {
  if (count % 10 == 1 && count % 100 != 11) {
    return '$count $singular';
  } else if (count % 10 >= 2 && count % 10 <= 4 && !(count % 100 >= 12 && count % 100 <= 14)) {
    return '$count $dual';
  } else {
    return '$count $plural';
  }
}