import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../data/models/transaction_model.dart';

class HomeController extends GetxController {
  final box = GetStorage();
  static const storageKey = 'transactions';

  RxList<TransactionModel> transactions = <TransactionModel>[].obs;

  // ================= FILTER =================
  RxString filterType = 'Semua'.obs;

  void setFilter(String value) {
    filterType.value = value;
  }

  // ================= INIT STORAGE =================
  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    final data = box.read(storageKey);

    if (data != null) {
      transactions.value = List<TransactionModel>.from(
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

  void saveData() {
    final data = transactions
        .map((e) => {
              'title': e.title,
              'amount': e.amount,
              'type': e.type,
              'date': e.date.toIso8601String(),
            })
        .toList();

    box.write(storageKey, data);
  }

  // ================= CALCULATIONS =================
  int get totalIncome => transactions
      .where((e) => e.type == 'Pemasukan')
      .fold(0, (a, b) => a + b.amount);

  int get totalExpense => transactions
      .where((e) => e.type == 'Pengeluaran')
      .fold(0, (a, b) => a + b.amount);

  int get balance => totalIncome - totalExpense;

  // ================= FILTERED LIST =================
  List<TransactionModel> get filteredTransactions {
    return transactions.where((e) {
      return filterType.value == 'Semua' ||
          e.type == filterType.value;
    }).toList();
  }

  // ================= CRUD =================
  void addTransaction(TransactionModel data) {
    transactions.add(data);
    saveData();
  }

  void updateTransaction(TransactionModel oldData, TransactionModel newData) {
    final index = transactions.indexOf(oldData);

    if (index != -1) {
      transactions[index] = newData;
      transactions.refresh();
      saveData();
    }
  }

  // ================= DELETE + UNDO =================
  TransactionModel? _lastDeleted;
  int? _lastIndex;

  void deleteTransaction(int index) {
    _lastDeleted = transactions[index];
    _lastIndex = index;

    transactions.removeAt(index);
    saveData();
  }

  void undoDelete() {
    if (_lastDeleted != null && _lastIndex != null) {
      transactions.insert(_lastIndex!, _lastDeleted!);
      saveData();

      _lastDeleted = null;
      _lastIndex = null;
    }
  }
}