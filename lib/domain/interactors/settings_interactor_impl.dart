
import 'package:bluster_mobile/data/repository/token_repository_impl.dart';
import 'package:bluster_mobile/features/settings/domain/interactor/settings_interactor.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

class SettingsInteractorImpl implements SettingsInteractor{
  @override
  Future<Either<DataError, bool>> logout() async{
    return await tokenRepositoryImpl.logout();
  }
}

final settingsInteractorImpl = SettingsInteractorImpl();