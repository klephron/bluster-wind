
import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/ui/user_card/user_card_model.dart';
import 'package:bluster_mobile/core/utils/date_converter.dart';

class FollowersEntity {
  int? totalPages;
  int? totalElements;
  int? size;
  List<Content> content;
  int? number;
  int? numberOfElements;
  bool? first;
  bool? last;
  bool? empty;

  FollowersEntity(
      {this.totalPages,
        this.totalElements,
        this.size,
        required this.content,
        this.number,
        this.numberOfElements,
        this.first,
        this.last,
        this.empty});

  void updateFollowersEntity(FollowersEntity entity){
    totalPages = entity.totalPages ?? totalPages;
    totalElements = entity.totalElements ?? totalElements;
    size = entity.size ?? size;
    content.addAll(entity.content);
    number = entity.number ?? number;
    numberOfElements = entity.numberOfElements ?? numberOfElements;
    first = entity.first ?? first;
    last = entity.last ?? last;
    empty = entity.empty ?? empty;
  }

  List<UserCardModel> convertToUserCards(){
    List<UserCardModel> userCards = [];
      for (Content? content in content) {
        userCards.add(UserCardModel(
          userId: content?.id,
          avatar: '',
          username: content?.username,
          firstname: content?.firstname,
          lastname: content?.lastname,
          age: DateConverter.getAge(content?.birthDate),
          location: content?.location,
          gender: content?.sex,
          isMine: content?.isMine ?? false
        ));
      }
    return userCards;
  }
}

class Content {
  int? id;
  String? username;
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  String? phone;
  DateTime? birthDate;
  GenderEnum? sex;
  String? location;
  int? followers;
  int? followings;
  bool? followsYou;
  bool? isFollowed;
  AccountPrivacyEnum? accountType;
  bool? isMine;

  Content(
      {this.id,
        this.username,
        this.firstname,
        this.lastname,
        this.aboutMe,
        this.email,
        this.phone,
        this.birthDate,
        this.sex,
        this.location,
        this.followers,
        this.followings,
        this.followsYou,
        this.isFollowed,
        this.accountType,
        this.isMine});
}