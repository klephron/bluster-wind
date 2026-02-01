import 'package:bluster_mobile/core/ui/poll_design_color_enum.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/core/utils/time_ago_converter.dart';

class FeedEntity {
  int? totalElements;
  final List<Content> content;

  FeedEntity({
    this.totalElements = 0,
    required this.content,
  });

  // обновление списка постов
  void updateDiscussionList(FeedEntity? response) {
    totalElements = response?.totalElements ?? 0;
    //content.addAll(response.content);
    content.addAll(response?.content ?? List.empty());
  }

  //преобразование в PostCardModel для отображения
  List<PostCardModel> convertToPostCardList() {
    return content.map((contentItem) {
      return PostCardModel(
        discussionId: contentItem.discussionId ?? 0,
        createdBy: contentItem.createdBy ?? 'Unknown',
        userId: contentItem.userId ?? 0,
        title: contentItem.title ?? 'Unknown',
        text: contentItem.text ?? 'Unknown',
        createdDate: formatDateTimeAgo(DateConverter.timestampToDatetime(contentItem.createdDate)),
        commentsAmount: contentItem.countOfComments ?? 0,
        viewsAmount: contentItem.watchCount ?? 0,
        likesAmount: contentItem.countLikes ?? 0,
        image: 'Image',
        color: getEnumColorFromString(contentItem.discussionDesign ?? DiscussionDesignColorEnum.BLACK.name),
      );
    }).toList();
  }
}

class Content {
  int? discussionId;
  String? title;
  String? text;
  String? createdBy;
  int? userId;
  double? createdDate;
  String? discussionDesign;
  bool? isPollInside;
  List<Tags>? tags;
  int? countLikes;
  int? countOfComments;
  List<Comments>? comments;
  int? watchCount;

  Content(
      {this.discussionId,
        this.title,
        this.text,
        this.createdBy,
        this.userId,
        this.createdDate,
        this.discussionDesign,
        this.isPollInside,
        this.tags,
        this.countLikes,
        this.countOfComments,
        this.comments,
        this.watchCount});
}

class Tags {
  String? title;

  Tags({this.title});
}

class Comments {
  int? id;
  String? text;
  int? parentCommentId;
  int? countLikes;
  int? countDislikes;
  double? createdDate;

  Comments(
      {this.id,
        this.text,
        this.parentCommentId,
        this.countLikes,
        this.countDislikes,
        this.createdDate});
}
