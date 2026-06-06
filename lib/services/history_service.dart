import '../models/order_history.dart';

class HistoryService {
  static void tambahRiwayat({
    required Map<String, int> pesanan,
    required int total,
  }) {
    OrderHistory.history.add({
      "tanggal": DateTime.now().toString(),
      "pesanan": Map<String, int>.from(pesanan),
      "total": total,
    });
  }

  static List<Map<String, dynamic>> getRiwayat() {
    return OrderHistory.history;
  }

  static bool isKosong() {
    return OrderHistory.history.isEmpty;
  }

  static void hapusSemua() {
    OrderHistory.history.clear();
  }
}