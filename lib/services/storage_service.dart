import 'package:hive/hive.dart';
import '../screens/transaction_model.dart';

class StorageService {
  static const String boxName = "transactions";

  static Future<Box<TransactionModel>> openBox() async {
    return await Hive.openBox<TransactionModel>(boxName);
  }
}