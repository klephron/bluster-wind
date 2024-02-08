import 'package:freezed_annotation/freezed_annotation.dart';
part 'either.freezed.dart';

@freezed
class Either<L,R> with _$Either{
  factory Either.left (L left) = _EitherLeft ;
  factory Either.right  (R right) = _EitherRight ;
}