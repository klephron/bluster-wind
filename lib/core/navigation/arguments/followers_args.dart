
import 'package:bluster_mobile/features/followers/presentation/resources/followers_type_enum.dart';

class FollowersArgs{
  final FollowersTypeEnum followersType;
  final int userId;
  final int followersAmount;

  FollowersArgs({required this.followersType, required this.userId, required this.followersAmount});
}