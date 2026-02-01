import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/features/followers/domain/entity/followers_entity.dart';
import 'package:bluster_mobile/network/dto/followers/followers_response.dart';

// не все поля преобразованы тк не нужны
extension FollowersMapper on FollowersResponse {
  FollowersEntity toEntity() {
    return FollowersEntity(
        totalPages: totalPages,
        totalElements: totalElements,
        size: size,
        content: content?.map((content) => content.toEntity()).toList() ?? [],
        number: number,
        numberOfElements: numberOfElements,
        first: first,
        last: last,
        empty: empty);
  }
}

extension ContentFollowersMapper on ContentResponse {
  Content toEntity() {
    return Content(
        id: id,
        username: username,
        firstname: firstname,
        lastname: lastname,
        aboutMe: aboutMe,
        email: email,
        phone: phone,
        birthDate: DateConverter.timestampToDatetime(birthDate),
        sex: sex == GenderEnum.MALE.name ? GenderEnum.MALE : GenderEnum.FEMALE,
        location: location,
        followers: followers,
        followings: followings,
        followsYou: followsYou,
        isFollowed: isFollowed,
        accountType: accountType == AccountPrivacyEnum.PRIVATE.name
            ? AccountPrivacyEnum.PRIVATE
            : AccountPrivacyEnum.PUBLIC,
        isMine: isMine);

  }
}
