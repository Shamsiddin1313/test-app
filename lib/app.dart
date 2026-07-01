import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_theme.dart';
import 'package:test_project/features/expenses/bloc/expenses_bloc.dart';
import 'package:test_project/features/expenses/view/expenses_screen.dart';
import 'package:test_project/features/settlement/view/settlement_screen.dart';

class HisobApp extends StatelessWidget {
  const HisobApp({super.key});

  Widget get app => MaterialApp(
    title: "Hisob bo'lishish",
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    home: const Home(),
  );

  @override
  Widget build(BuildContext context) =>
      BlocProvider(create: (_) => ExpensesBloc(), child: app);
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int index = 0;
  static const screens = [ExpensesScreen(), SettlementScreen()];

  Widget get body => IndexedStack(index: index, children: screens);

  Widget get navBar => NavigationBar(
    selectedIndex: index,
    onDestinationSelected: (i) => setState(() => index = i),
    backgroundColor: AppColors.surface,
    indicatorColor: AppColors.primary.withValues(alpha: 0.12),
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.receipt_long_outlined),
        selectedIcon: Icon(Icons.receipt_long, color: AppColors.primary),
        label: 'Xarajatlar',
      ),
      NavigationDestination(
        icon: Icon(Icons.account_balance_wallet_outlined),
        selectedIcon: Icon(
          Icons.account_balance_wallet,
          color: AppColors.primary,
        ),
        label: 'Yakuniy hisob',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: body, bottomNavigationBar: navBar);
}
