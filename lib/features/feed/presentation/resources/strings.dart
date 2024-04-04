
import 'package:bluster_mobile/features/feed/presentation/resources/search_modes_enum.dart';

class FeedStrings{
  static const searchHint = "Поиск";
  static const cancel = "Отменить";
  static const Map<SearchModeEnum, String> modes = {
    SearchModeEnum.all: "Все",
    SearchModeEnum.nick: "Ник",
    SearchModeEnum.post: "Пост",
    SearchModeEnum.tags: "Тэги",
  };

  static const noPosts = "Лента дискуссий пуста";
  static const noSubPosts = "Лента дискуссий подписок пуста";
}