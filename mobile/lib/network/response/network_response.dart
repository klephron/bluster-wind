import 'package:freezed_annotation/freezed_annotation.dart';
part 'network_response.g.dart';
@JsonSerializable()
class NetworkResponse{
  final dynamic data;
  final String? message;
  NetworkResponse({this.data, this.message});
  factory NetworkResponse.fromJson(Map<String, dynamic> json) => _$NetworkResponseFromJson(json);
  Map<String, dynamic> toJson() => _$NetworkResponseToJson(this);
}
