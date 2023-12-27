import 'dart:developer';

import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/domain/interactors/voting_interactor_impl.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/voting_entity.dart';
import 'package:flutter/material.dart';

class VotingViewModel extends ChangeNotifier {
  bool _pollVoted = false;

  int pollId = 0;
  int pollOptionalId = -1;
  String errorMessage = '';

  void checkField() {
    _pollVoted = pollOptionalId >= 0;
    notifyListeners();
  }

  String getErrorType(DataError? e) {
    String errorType = e?.when(
          noData: () => "Нет данных",
          network: (_, ne) => "${ne?.message}",
          other: (_, __) => "Неизвестная ошибка",
        ) ??
        "";
    return errorType;
  }

  Future<void> voting() async {
    final response = await votingInteractorImpl
        .voting(VotingEntity(pollId: pollId, pollOptionId: pollOptionalId));
    response.when(left: (left) {
      errorMessage = getErrorType(left);
      notifyListeners();
    }, right: (right) {
      //TODO: SUCCESS HANDLING
    });
  }
}
