import 'package:bluster_mobile/domain/interactors/create_post_interactor_impl.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/features/create_post/presentation/model/create_post_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/resources/poll_design_color_enum.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/cupertino.dart';

class CreatePostViewModel extends ChangeNotifier {
  final CreatePostModel createPostModel = CreatePostModel();
  DateTime selectedDate = DateTime.now();
  String selectedHours = "00";
  String selectedMinutes = "00";
  int currentOptionId = 2;
  bool timePickerOpened = false;

  set selectedPollStyle(index) {
    createPostModel.selectedPollStyle = index;
    checkFields();
  }

  void updateObservers() {
    notifyListeners();
  }

  int get selectedPollStyle => createPostModel.selectedPollStyle;

  Color get screenColor {
    return getColorFromSelectedStyle(createPostModel.selectedPollStyle);
  }

  void addAnswerField() {
    createPostModel.pollOptions
        .add(PollOptions(id: currentOptionId++, title: ''));
    checkFields();
  }

  void removeAnswerField() {
    createPostModel.pollOptions.removeLast();
    currentOptionId--;
    checkFields();
  }

  void checkFields() {
    createPostModel.allPollOptionsFilled =
        createPostModel.pollOptions.every((field) => field.title.isNotEmpty);
    createPostModel.styleSelected = createPostModel.selectedPollStyle != -1;
    createPostModel.hashtagsFilled = createPostModel.hashtags.isNotEmpty;
    createPostModel.headerFilled = createPostModel.discussionTitle.isNotEmpty;
    createPostModel.descriptionFilled =
        createPostModel.discussionText.isNotEmpty;
    createPostModel.dateFilled = DateTime.parse(_convertDateTimeToString())
        .isAfter(
            DateTime.now()); //проверка: выбранное время позже текущего времени
    createPostModel.isButtonEnabled = createPostModel.allPollOptionsFilled &&
        createPostModel.styleSelected &&
        createPostModel.hashtagsFilled &&
        createPostModel.headerFilled &&
        createPostModel.descriptionFilled &&
        createPostModel.dateFilled;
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

  String _convertDateTimeToString() {
    DateTime selectedDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      int.parse(selectedHours),
      int.parse(selectedMinutes),
    );
    return selectedDateTime.toUtc().toIso8601String();
  }

  String _convertPollDisignToString (int index){
    if (index >= 0 && index < PollDesignColorEnum.values.length) {
      return PollDesignColorEnum.values[index].name;
    } else {
      return PollDesignColorEnum.values[0].name;
    }
  }

  Future<void> createPost() async {
    final tags = _convertStringToPollTags(createPostModel.hashtags);

    final response = await createPostInteractorImpl.createPost(CreatePostEntity(
        discussionTitle: createPostModel.discussionTitle,
        discussionText: createPostModel.discussionText,
        pollTitle: createPostModel.discussionTitle,
        pollOptions: createPostModel.pollOptions,
        pollDesign: _convertPollDisignToString(selectedPollStyle),
        tags: tags,
        expirationPollDate: _convertDateTimeToString()));

    response.when(left: (e) {
      // TODO: обработка ошибки
    }, right: (right) {
      //TODO: обработка запроса с успешным выполнением
    });
  }
}
