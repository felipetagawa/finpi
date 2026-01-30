import 'package:flutter/material.dart';
import 'package:finpi/widgets/summary_card.dart';
import 'package:finpi/widgets/chart_section.dart';
import 'package:finpi/widgets/assets_list.dart';
import 'package:finpi/widgets/filter_section.dart';
import 'package:finpi/widgets/goals_section.dart';

class InvestmentsScreen extends StatelessWidget {
  const InvestmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          const SummaryCard(),
          const SizedBox(height: 16),
          const FilterSection(),
          const SizedBox(height: 16),
          const ChartSection(),
          const SizedBox(height: 16),
          const AssetsList(),
          const SizedBox(height: 16),
          const GoalsSection(),
          const SizedBox(height: 24),
          Center(
            child: Text(
              '© 2026 Finpi Labs. Todos os direitos reservados.',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey, fontSize: 10),
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
