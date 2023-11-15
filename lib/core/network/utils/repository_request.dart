import 'dart:developer';
import 'dart:io';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/errors/network_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:chopper/chopper.dart';

class RepositoryRequest {
  Future<Either<DataError, T>> request<T>(Future<Response<T>> fun) async {
    try {
      final response = await fun;
      return Either.right(response.body as T);
    } on SocketException catch (e) {
      log("SOCKET EXCEPTION: $e");
      return Either.left(DataError.network(
          networkError: NetworkError.noInternetConnection(),
          networkResponse: null));
    } on DataError catch (e) {
      return Either.left(e);
    } catch (e, s) {
      log("UNKNOWN ERROR: $e\n$s");
      return Either.left(DataError.other(object: e, stackTrace: s));
    }
  }
}
