import 'package:bluster_mobile/core/ui/gender_enum.dart';

class UserCardModel {
  int? userId;
  String? avatar;
  String? username;
  String? firstname;
  String? lastname;
  String? age;
  String? location;
  GenderEnum? gender;
  bool isMine;

  UserCardModel(
      {this.userId,
      this.avatar,
      this.username,
      this.firstname,
      this.lastname,
      this.age,
      this.location,
      this.gender,
      required this.isMine});
}
