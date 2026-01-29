import 'package:flutter/material.dart';
import 'package:finpi/widgets/custom_app_bar.dart';
import 'package:finpi/widgets/custom_bottom_nav_bar.dart';
import 'package:finpi/screens/finances_screen.dart';
import 'package:finpi/screens/investments_screen.dart';
import 'package:finpi/widgets/dashboard/net_worth_header.dart';
import 'package:finpi/widgets/dashboard/status_card.dart';
import 'package:finpi/widgets/dashboard/smart_alerts.dart';
import 'package:finpi/widgets/dashboard/minimal_chart.dart';
import 'package:finpi/widgets/navigation/action_menus.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 2) {
      _handleCentralAction();
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  void _handleCentralAction() {
    switch (_selectedIndex) {
      case 0: // Dashboard
      case 4: // Studies (Assuming index 4 is Studies based on Nav Bar)
        ActionMenus.showGeneralActionMenu(context);
        break;
      case 1: // Finances
        ActionMenus.showFinanceActionMenu(context);
        break;
      case 3: // Investments
        ActionMenus.showInvestmentActionMenu(context);
        break;
      default:
        ActionMenus.showGeneralActionMenu(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: _buildBody(),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildNewDashboard();
      case 1:
        return const FinancesScreen();
      case 3:
        return const InvestmentsScreen();
      default:
        return Center(
          child: Text(
            'Em Construção',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        );
    }
  }

  Widget _buildNewDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          const NetWorthHeader(),
          const SizedBox(height: 24),
          Row(
            children: [
              StatusCard(
                title: 'Finanças',
                mainValue: 'R\$ 12.450',
                subtitle: '+ R\$ 4.359',
                icon: Icons.account_balance_wallet,
                iconColor: Colors.blue,
                onTap: () => _onItemTapped(1),
              ),
              const SizedBox(width: 8),
              StatusCard(
                title: 'Investimentos',
                mainValue: 'R\$ 72.140',
                subtitle: '+ 3.2%',
                icon: Icons.show_chart,
                iconColor: Colors.green,
                onTap: () => _onItemTapped(3),
              ),
              const SizedBox(width: 8),
              StatusCard(
                title: 'Estudos',
                mainValue: '45%',
                subtitle: 'Fundos Imob.',
                icon: Icons.school,
                iconColor: Colors.purple,
                onTap: () => _onItemTapped(4),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const SmartAlertsSection(),
          const SizedBox(height: 24),
          const MinimalChart(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
