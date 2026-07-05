import 'package:get_storage/get_storage.dart';
import '../models/transaction_model.dart';

class StorageService {
  final box = GetStorage();

  static const key = 'transactions';

  void saveTransactions(List<TransactionModel> data) {
    final jsonList = data
        .map((e) => {
              'title': e.title,
              'amount': e.amount,
              'type': e.type,
              'date': e.date.toIso8601String(),
            })
        .toList();

    box.write(key, jsonList);
  }

  List<TransactionModel> readTransactions() {
    final data = box.read(key);

    if (data == null) return [];

    return List<TransactionModel>.from(
      data.map(
        (e) => TransactionModel(
          title: e['title'],
          amount: e['amount'],
          type: e['type'],
          date: DateTime.parse(e['date']),
        ),
      ),
    );
  }
}