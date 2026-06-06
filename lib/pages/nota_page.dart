import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import 'payment_page.dart';

class NotaPage extends StatelessWidget {
  final Map<String, int> cart;

  const NotaPage({
    super.key,
    required this.cart,
  });

  int getHarga(String nama) {
    return menuData.firstWhere(
      (item) => item.nama == nama,
    ).harga;
  }

  @override
  Widget build(BuildContext context) {
    int subtotal = 0;

    cart.forEach((nama, jumlah) {
      subtotal += getHarga(nama) * jumlah;
    });

    final int pajak = (subtotal * 0.1).toInt();
    final int total = subtotal + pajak;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F1),

      body: SafeArea(
        child: Center(
          child: Container(
            width: 700,
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),

            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFF6B35),
                        Color(0xFFFF914D),
                      ],
                    ),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),

                  child: const Row(
                    children: [
                      Icon(
                        Icons.receipt_long,
                        color: Colors.white,
                        size: 32,
                      ),

                      SizedBox(width: 12),

                      Text(
                        "Ringkasan Pesanan",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "SAKURABA RAMEN",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Periksa kembali pesanan Anda",
                            style: TextStyle(
                              color: Colors.black54,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        Expanded(
                          child: ListView(
                            children: cart.entries.map((entry) {
                              final harga =
                                  getHarga(entry.key);

                              final totalItem =
                                  harga * entry.value;

                              return Container(
                                margin:
                                    const EdgeInsets.only(
                                  bottom: 12,
                                ),
                                padding:
                                    const EdgeInsets.all(
                                  18,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color: const Color(
                                    0xFFFFF5EE,
                                  ),
                                  borderRadius:
                                      BorderRadius
                                          .circular(18),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                        children: [
                                          Text(
                                            entry.key,
                                            style:
                                                const TextStyle(
                                              fontSize: 16,
                                              fontWeight:
                                                  FontWeight
                                                      .bold,
                                            ),
                                          ),

                                          const SizedBox(
                                            height: 4,
                                          ),

                                          Text(
                                            "${entry.value} x ¥$harga",
                                            style:
                                                const TextStyle(
                                              color: Colors
                                                  .black54,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Text(
                                      "¥$totalItem",
                                      style:
                                          const TextStyle(
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const Divider(
                          height: 40,
                        ),

                        _rowHarga(
                          "Subtotal",
                          "¥$subtotal",
                        ),

                        const SizedBox(height: 12),

                        _rowHarga(
                          "Pajak (10%)",
                          "¥$pajak",
                        ),

                        const SizedBox(height: 20),

                        Container(
                          padding:
                              const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFFFF5EE,
                            ),
                            borderRadius:
                                BorderRadius.circular(
                              20,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Text(
                                "TOTAL",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              const Spacer(),

                              Text(
                                "¥$total",
                                style:
                                    const TextStyle(
                                  fontSize: 26,
                                  fontWeight:
                                      FontWeight.bold,
                                  color: Color(
                                    0xFFFF6B35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          height: 65,
                          child: ElevatedButton(
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(
                                0xFFFF6B35,
                              ),
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  20,
                                ),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      PaymentPage(
                                    cart: cart,
                                    total: total,
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              "Lanjut ke Pembayaran",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _rowHarga(
    String label,
    String value,
  ) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}