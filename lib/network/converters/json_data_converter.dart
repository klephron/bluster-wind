import 'dart:async';

import 'package:bluster_mobile/network/response/network_response.dart';
import 'package:chopper/chopper.dart';

typedef JsonFactory<T> = T Function(Map<String, dynamic> json);

class JsonDataConverter implements Converter {
  final _jsonConverter = const JsonConverter();
  final Map<Type, JsonFactory> factories;
  JsonDataConverter(this.factories);

  T? _decodeMap<T>(Map<String, dynamic> values) {
    /// Get jsonFactory using Type parameters
    /// if not found or invalid, throw error or return null
    final jsonFactory = factories[T];
    if (jsonFactory == null || jsonFactory is! JsonFactory<T>) {
      /// throw serializer not found error;
      return null;
    }

    return jsonFactory(values);
  }

  List<T> _decodeList<T>(Iterable values) =>
      values.where((v) => v != null).map<T>((v) => _decode<T>(v)).toList();

  dynamic _decode<T>(entity) {
    if (entity is Iterable) return _decodeList<T>(entity as List);

    if (entity is Map) return _decodeMap<T>(entity as Map<String, dynamic>);

    if (entity is! T) throw Exception("Wrong type");

    return entity;
  }

  @override
  FutureOr<Response<ResultType>> convertResponse<ResultType, Item>(
      Response response,
      ) async {
    final jsonResponse = await _jsonConverter.convertResponse(response);
    late final dynamic convertedBody;
    try {
      final networkResponse = NetworkResponse.fromJson(jsonResponse.body);
      convertedBody = _decode<Item>(networkResponse.data);
    }
    catch (e) {
      convertedBody = _decode<Item>(jsonResponse.bodyString);
    }

    return jsonResponse.copyWith<ResultType>(body: convertedBody);
  }

  @override
  Request convertRequest(Request request) => _jsonConverter.convertRequest(request);
}