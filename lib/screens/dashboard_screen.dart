import 'package:flutter/material.dart';
import 'package:finpi/widgets/custom_app_bar.dart';
import 'package:finpi/widgets/custom_bottom_nav_bar.dart';
import 'package:finpi/widgets/summary_card.dart';
import 'package:finpi/widgets/chart_section.dart';
import 'package:finpi/widgets/assets_list.dart';
import 'package:finpi/widgets/goals_section.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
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
            SizedBox(height: 80), // Bottom padding for scrolling
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
