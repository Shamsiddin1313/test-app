import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:test_project/domain/models/person.dart';

part 'settlement.freezed.dart';

@freezed
abstract class SettlementModel with _$SettlementModel {
  const factory SettlementModel({
    required PersonModel from,
    required PersonModel to,
    required int amount,
  }) = _SettlementModel;
}
