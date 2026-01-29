import '../../domain/models/transaction.dart';
import '../../domain/services/transaction_service.dart';

class MockTransactionService implements TransactionService {
  @override
  Future<List<Transaction>> getTransactions() async {
    // Simulating network delay
    await Future.delayed(const Duration(milliseconds: 800));

    return [
      Transaction(
        id: '1',
        title: 'Salário Mensal',
        amount: 5500.00,
        date: DateTime.now().subtract(const Duration(days: 2)),
        category: 'Trabalho',
        type: TransactionType.income,
      ),
      Transaction(
        id: '2',
        title: 'Mercado Semanal',
        amount: 450.75,
        date: DateTime.now().subtract(const Duration(days: 1)),
        category: 'Alimentação',
        type: TransactionType.expense,
      ),
      Transaction(
        id: '3',
        title: 'Aporte Tesouro Direto',
        amount: 500.00,
        date: DateTime.now().subtract(const Duration(days: 5)),
        category: 'Investimentos',
        type: TransactionType.investment,
        isReconciled: true,
      ),
      Transaction(
        id: '4',
        title: 'Netflix',
        amount: 55.90,
        date: DateTime.now(),
        category: 'Lazer',
        type: TransactionType.expense,
      ),
      Transaction(
        id: '5',
        title: 'Compra de Ações PETR4',
        amount: 1200.00,
        date: DateTime.now().subtract(const Duration(days: 10)),
        category: 'Investimentos',
        type: TransactionType.investment,
        isReconciled: false, // Pending reconciliation
      ),
      Transaction(
        id: '6',
        title: 'Projeto Freelance',
        amount: 1200.00,
        date: DateTime.now().subtract(const Duration(days: 15)),
        category: 'Trabalho',
        type: TransactionType.income,
      ),
    ];
  }
}
