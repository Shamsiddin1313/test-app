import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_project/features/settlement/widgets/empty_settlement.dart';

import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';
import 'package:test_project/features/expenses/bloc/expenses_bloc.dart';
import 'package:test_project/features/settlement/widgets/balance_tile.dart';
import 'package:test_project/features/settlement/widgets/settlement_tile.dart';

class SettlementScreen extends StatelessWidget {
  const SettlementScreen({super.key});

  AppBar get appBar => AppBar(title: const Text('Yakuniy hisob'));

  Widget get paymentsHeader => Padding(
    padding: const EdgeInsets.only(left: AppSpacing.xs, bottom: AppSpacing.md),
    child: Text(
      "TO'LOVLAR",
      style: AppTextStyles.caption.copyWith(
        letterSpacing: 0.5,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  Widget get noPayments => Padding(
    padding: const EdgeInsets.all(AppSpacing.lg),
    child: Text(
      'Hamma hisob-kitob teng — to\'lov shart emas.',
      style: AppTextStyles.body,
    ),
  );

  Widget list(ExpensesState state) => ListView(
    padding: const EdgeInsets.all(AppSpacing.lg),
    children: [
      for (final balance in state.balances) ...[
        BalanceTile(balance: balance),
        const SizedBox(height: AppSpacing.md),
      ],
      const SizedBox(height: AppSpacing.sm),
      paymentsHeader,
      if (state.settlements.isEmpty)
        noPayments
      else
        for (final settlement in state.settlements) ...[
          SettlementTile(settlement: settlement),
          const SizedBox(height: AppSpacing.md),
        ],
    ],
  );

  Widget get body => BlocBuilder<ExpensesBloc, ExpensesState>(
    builder: (context, state) =>
        state.hasNoExpenses ? const EmptySettlement() : list(state),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: appBar,
    body: SafeArea(top: false, child: body),
  );
}
