import 'package:get/get.dart';
import '../controllers/filter_transaction_controller.dart';

class FilterTransactionBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(FilterTransactionController());
  }
}