import 'package:bluster_mobile/domain/interactors/create_post_interactor_impl.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/cupertino.dart';

class CreatePostViewModel extends ChangeNotifier {
  bool _allPollOptionsFilled = false;
  bool _styleSelected = false;
  bool _hashtagsFilled = false;
  bool _headerFilled = false;
  bool _descriptionFilled = false;

  bool isButtonEnabled = false;

  int _selectedPollStyle = -1;
  String discussionTitle = "";
  String discussionText = "";
  String hashtags = "";
  List<PollOptions> pollOptions = [
    PollOptions(title: ""),
    PollOptions(title: "")
  ];

  set selectedPollStyle(index) {
    _selectedPollStyle = index;
    checkFields();
  }

  int get selectedPollStyle => _selectedPollStyle;

  Color get screenColor {
    return getColorFromSelectedStyle(_selectedPollStyle);
  }

  void addAnswerField() {
    pollOptions.add(PollOptions(title: ''));
    checkFields();
  }

  void removeAnswerField() {
    pollOptions.removeLast();
    checkFields();
  }

  void checkFields() {
    _allPollOptionsFilled =
        pollOptions.every((field) => field.title.isNotEmpty);
    _styleSelected = _selectedPollStyle != -1;
    _hashtagsFilled = hashtags.isNotEmpty;
    _headerFilled = discussionTitle.isNotEmpty;
    _descriptionFilled = discussionText.isNotEmpty;

    isButtonEnabled = _allPollOptionsFilled &&
        _styleSelected &&
        _hashtagsFilled &&
        _headerFilled &&
        _descriptionFilled;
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

  List<PollTags> _convertStringToPollTags(String tags) {
    final List<String> words = tags.split(' ');
    final List<PollTags> pollTagsList = [];

    for (final word in words) {
      if (word.isNotEmpty && !word.startsWith('#')) {
        pollTagsList.add(PollTags(title: '#$word'));
      } else if (word.startsWith('#')) {
        pollTagsList.add(PollTags(title: word));
      }
    }
    return pollTagsList;
  }

  Future<void> createPost() async {
    final tags = _convertStringToPollTags(hashtags);

    final response = await createPostInteractorImpl.createPost(CreatePostEntity(
        discussionTitle: discussionTitle,
        discussionText: discussionText,
        pollTitle: discussionTitle,
        pollOptions: pollOptions,
        tags: tags));

    response.when(left: (e) {
      // TODO: обработка ошибки
    }, right: (right) {
      //TODO: обработка запроса с успешным выполнением
    });
  }
}
