
import 'package:bluster_mobile/features/followers/presentation/resources/followers_type_enum.dart';

class FollowersArgs{
  final FollowersTypeEnum followersType;
  final int userId;
  final String support; // для различия отображения "Вы поддерживаете" или "Поддерживает" (мои/чужие подписки/подписчики)

  FollowersArgs({required this.followersType, required this.userId, required this.support});
}