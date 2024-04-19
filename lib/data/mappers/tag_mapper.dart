
import 'package:bluster_mobile/features/tags/domain/entity/tag_entity.dart';
import 'package:bluster_mobile/network/dto/tag/tag_request.dart';
import 'package:bluster_mobile/network/dto/tag/tag_response.dart';

extension TagEntityToRequest on TagEntity {
  TagRequest toRequest() {
    return TagRequest(
      title: title
    );
  }
}

extension TagResponseToEntity on TagResponse {
  TagEntity toEntity() {
    return TagEntity(
        title: title
    );
  }
}