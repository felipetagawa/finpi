import '../models/transaction.dart';

abstract class TransactionService {
  Future<List<Transaction>> getTransactions();
}
