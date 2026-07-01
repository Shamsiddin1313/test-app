import 'package:freezed_annotation/freezed_annotation.dart';

part 'person.freezed.dart';

@freezed
abstract class PersonModel with _$PersonModel {
  const factory PersonModel({required String id, required String name}) =
      _PersonModel;
}
