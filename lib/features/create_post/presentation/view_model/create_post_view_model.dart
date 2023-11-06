import 'package:bluster_mobile/domain/interactors/create_post_interactor_impl.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/cupertino.dart';

class CreatePostViewModel extends ChangeNotifier{

  bool _allFieldsFilled = false;
  bool _styleSelected = false;
  bool _hashtagsFilled = false;
  bool _headerFilled = false;
  bool _descriptionFilled = false;

  bool isButtonEnabled = false;

  final List<String> answerFields = ["", ""];
  int _selectedPollStyle = -1;
  String discussionTitle = "";
  String discussionText = "";
  final List<String> hashtags = [];

  set selectedPollStyle(index) {
    _selectedPollStyle = index;
    checkFields();
  }
  int get selectedPollStyle => _selectedPollStyle;

  Color get screenColor {
    return getColorFromSelectedStyle(_selectedPollStyle);
  }

  void addAnswerField() {
    answerFields.add('');
    checkFields();
  }

  void removeAnswerField() {
    answerFields.removeLast();
    checkFields();
  }

  void checkFields(){
    _allFieldsFilled = answerFields.every((field) => field.isNotEmpty);
    _styleSelected = _selectedPollStyle != -1;
    _hashtagsFilled = hashtags.length >= 3;
    _headerFilled = discussionTitle.isNotEmpty;
    _descriptionFilled = discussionText.isNotEmpty;

    isButtonEnabled = _allFieldsFilled && _styleSelected && _headerFilled;
    print("allFieldsFilled $hashtags styleSelected $_styleSelected answerFields $answerFields isButtonEnabled $isButtonEnabled _postHeader $discussionTitle");
    notifyListeners();
  }

  //TODO временно так
  Color getColorFromSelectedStyle(int selectedPollStyle) {
    switch (selectedPollStyle) {
      case 0:
        return AppColors.black;
      case 1:
        return AppColors.green;
      case 2:
        return AppColors.moodYellow;
      case 3:
        return AppColors.moodPink;
      case 4:
        return AppColors.moodBlue;
      case 5:
        return AppColors.moodRed;
      default:
        return AppColors.stroke;
    }
  }

  //TODO временно так
  List<PollOptions> pollOptions = [
    const PollOptions(title: 'Option 1'),
    const PollOptions(title: 'Option 2'),
    // Add more options as needed
  ];

  //TODO временно так
  List<PollTags> tags = [
    PollTags(title: 'Tag 1'),
    PollTags(title: 'Tag 2'),
    // Add more tags as needed
  ];

  //TODO временно так
  Future<void> createPost() async{
    final response = CreatePostInteractorImpl().createPost(
      CreatePostEntity(
          discussionTitle: discussionTitle,
          discussionText: discussionText,
          pollTitle: discussionTitle,
          pollOptions: pollOptions,
          tags: tags)
    );
  }
}