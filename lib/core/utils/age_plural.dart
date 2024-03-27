extension PluralAge on int {
  String pluralAge() {
    if (this % 10 == 1 && this != 11) {
      return '$this год';
    } else if ((this % 10 >= 2 && this % 10 <= 4) && !(this >= 12 && this <= 14)) {
      return '$this года';
    } else {
      return '$this лет';
    }
  }
}