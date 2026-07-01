import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:test_project/domain/models/person.dart';

part 'balance.freezed.dart';

@freezed
abstract class BalanceModel with _$BalanceModel {
  const BalanceModel._();

  const factory BalanceModel({
    required PersonModel person,
    required int amount,
  }) = _BalanceModel;

  bool get isCreditor => amount > 0;
  bool get isDebtor => amount < 0;
  bool get isSettled => amount == 0;
}
