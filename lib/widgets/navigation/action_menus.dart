import 'package:flutter/material.dart';

class ActionMenus {
  static void showGeneralActionMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Nova Movimentação',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildActionItem(
                context,
                icon: Icons.arrow_downward,
                color: Colors.green,
                label: 'Adicionar Receita',
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Navigate to Add Income
                },
              ),
              _buildActionItem(
                context,
                icon: Icons.arrow_upward,
                color: Colors.red,
                label: 'Adicionar Despesa',
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Navigate to Add Expense
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static void showFinanceActionMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Transação Financeira',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildActionItem(
                context,
                icon: Icons.add_circle_outline,
                color: Theme.of(context).colorScheme.primary,
                label: 'Nova Transação',
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Handle New Transaction
                },
              ),
              _buildActionItem(
                context,
                icon: Icons.sync_alt,
                color: Colors.orange,
                label: 'Transferência',
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Handle Transfer
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static void showInvestmentActionMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Investimento',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildActionItem(
                context,
                icon: Icons.trending_up,
                color: Colors.green,
                label: 'Novo Aporte',
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Handle Buy
                },
              ),
              _buildActionItem(
                context,
                icon: Icons.trending_down,
                color: Colors.red,
                label: 'Resgate',
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Handle Sell
                },
              ),
            ],
          ),
        );
      },
    );
  }

  static Widget _buildActionItem(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color),
      ),
      title: Text(label, style: Theme.of(context).textTheme.bodyLarge),
      onTap: onTap,
    );
  }
}
