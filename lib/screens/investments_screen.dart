import 'package:flutter/material.dart';
import 'package:finpi/widgets/summary_card.dart';
import 'package:finpi/widgets/chart_section.dart';
import 'package:finpi/widgets/assets_list.dart';
import 'package:finpi/widgets/goals_section.dart';

class InvestmentsScreen extends StatelessWidget {
  const InvestmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: const [
          SummaryCard(),
          SizedBox(height: 16),
          ChartSection(),
          SizedBox(height: 16),
          AssetsList(),
          SizedBox(height: 16),
          GoalsSection(),
          SizedBox(height: 80),
        ],
      ),
    );
  }
}
