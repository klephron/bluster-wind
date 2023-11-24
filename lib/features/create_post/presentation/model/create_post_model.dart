import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';

class CreatePostModel {
  bool allPollOptionsFilled;
  bool styleSelected;
  bool hashtagsFilled;
  bool headerFilled;
  bool descriptionFilled;
  bool dateFilled;
  bool isButtonEnabled;

  int selectedPollStyle;
  String discussionTitle;
  String discussionText;
  String hashtags;
  List<PollOptions> pollOptions;

  CreatePostModel(
      {this.allPollOptionsFilled = false,
      this.styleSelected = false,
      this.hashtagsFilled = false,
      this.headerFilled = false,
      this.descriptionFilled = false,
      this.dateFilled = false,
      this.isButtonEnabled = false,
      this.selectedPollStyle = -1,
      this.discussionTitle = "",
      this.discussionText = "",
      this.hashtags = "",
      List<PollOptions>? pollOptions})
      : pollOptions =
            pollOptions ?? [PollOptions(id: 0, title: ""), PollOptions(id: 1, title: "")];
}
