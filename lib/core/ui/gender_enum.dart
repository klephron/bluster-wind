
enum GenderEnum {
  MALE, FEMALE
}

extension GenderExtension on GenderEnum {
  String get transcription {
    switch (this) {
      case GenderEnum.MALE:
        return 'Парень';
      case GenderEnum.FEMALE:
        return 'Девушка';
    }
  }
}