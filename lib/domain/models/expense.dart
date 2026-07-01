import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense.freezed.dart';

@freezed
abstract class ExpenseModel with _$ExpenseModel {
  const ExpenseModel._();

  const factory ExpenseModel({
    required String id,

    required String title,

    required int amount,

    required String payerId,

    required List<String> participantIds,
  }) = _ExpenseModel;

  int get participantCount => participantIds.length;
}
