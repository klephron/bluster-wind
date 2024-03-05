
import 'package:bluster_mobile/core/ui/user_card/user_card_model.dart';
import 'package:bluster_mobile/domain/interactors/followers_interactor_impl.dart';
import 'package:bluster_mobile/features/followers/domain/entity/followers_entity.dart';
import 'package:bluster_mobile/features/followers/presentation/resources/followers_type_enum.dart';
import 'package:flutter/cupertino.dart';
import 'package:logger/logger.dart';

class FollowersViewModel extends ChangeNotifier{
  int page = 0;
  int size = 8;

  FollowersEntity followersEntity = FollowersEntity(content: []);
  List<UserCardModel> usersCardList = [];

  Future<void> refresh(int userId, FollowersTypeEnum followersType, bool fullRefresh) async {
    if(fullRefresh) {
      followersEntity.content.clear();
      usersCardList.clear();
      page = 0;
    }

    switch (followersType){
      case FollowersTypeEnum.FOLLOWERS:
        await getFollowers(userId);
        break;
      case FollowersTypeEnum.FOLLOWINGS:
        await getFollowings(userId);
        break;
    }
    if(fullRefresh) page++;
  }

  Future<void> getFollowers(int userId) async{
    final response = await followersInteractorImpl.getFollowers(userId, page, size);
    response.when(
        left: (left) {
          Logger().d("Error while getting followers.");
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully got followers");
          followersEntity.updateFollowersEntity(right as FollowersEntity);
          usersCardList = followersEntity.convertToUserCards();
        }
    );
    notifyListeners();
  }

  Future<void> getFollowings(int userId) async{
    final response = await followersInteractorImpl.getFollowings(userId, page, size);
    response.when(
        left: (left) {
          Logger().d("Error while getting followings.");
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully got followings");
          followersEntity.updateFollowersEntity(right as FollowersEntity);
          usersCardList = followersEntity.convertToUserCards();
        }
    );
    notifyListeners();
  }
}