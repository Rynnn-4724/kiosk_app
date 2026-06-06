import 'package:flutter/material.dart';

import '../services/history_service.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final history = HistoryService.getRiwayat();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F1),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),

              child: Row(
                children: [
                  IconButton(
                    onPressed: () =>
                        Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios,
                    ),
                  ),

                  const SizedBox(width: 8),

                  const Text(
                    "Riwayat Pesanan",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: history.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.receipt_long,
                            size: 100,
                            color: Colors.black26,
                          ),

                          SizedBox(height: 16),

                          Text(
                            "Belum ada riwayat pesanan",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding:
                          const EdgeInsets.all(24),
                      itemCount: history.length,
                      itemBuilder:
                          (context, index) {
                        final item =
                            history[index];

                        return Container(
                          margin:
                              const EdgeInsets.only(
                            bottom: 20,
                          ),
                          decoration:
                              BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius
                                    .circular(
                              24,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withValues(
                                  alpha: 0.06,
                                ),
                                blurRadius: 18,
                                offset:
                                    const Offset(
                                  0,
                                  8,
                                ),
                              ),
                            ],
                          ),

                          child: Padding(
                            padding:
                                const EdgeInsets
                                    .all(20),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding:
                                          const EdgeInsets
                                              .all(
                                        10,
                                      ),
                                      decoration:
                                          BoxDecoration(
                                        color:
                                            const Color(
                                          0xFFFFF5EE,
                                        ),
                                        borderRadius:
                                            BorderRadius
                                                .circular(
                                          12,
                                        ),
                                      ),
                                      child:
                                          const Icon(
                                        Icons
                                            .receipt,
                                        color:
                                            Color(
                                          0xFFFF6B35,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(
                                      width: 12,
                                    ),

                                    Expanded(
                                      child:
                                          Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                        children: [
                                          Text(
                                            "Pesanan #${history.length - index}",
                                            style:
                                                const TextStyle(
                                              fontSize:
                                                  18,
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),

                                          Text(
                                            item['tanggal'],
                                            style:
                                                const TextStyle(
                                              color:
                                                  Colors.black54,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 20,
                                ),

                                const Divider(),

                                const SizedBox(
                                  height: 10,
                                ),

                                ...item['pesanan']
                                    .entries
                                    .map<Widget>(
                                  (e) {
                                    return Padding(
                                      padding:
                                          const EdgeInsets
                                              .only(
                                        bottom:
                                            8,
                                      ),
                                      child:
                                          Row(
                                        children: [
                                          Expanded(
                                            child:
                                                Text(
                                              e.key,
                                            ),
                                          ),
                                          Text(
                                            "x${e.value}",
                                            style:
                                                const TextStyle(
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),

                                const SizedBox(
                                  height: 12,
                                ),

                                const Divider(),

                                const SizedBox(
                                  height: 8,
                                ),

                                Row(
                                  children: [
                                    const Text(
                                      "Total",
                                      style:
                                          TextStyle(
                                        fontSize:
                                            18,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),

                                    const Spacer(),

                                    Text(
                                      "¥${item['total']}",
                                      style:
                                          const TextStyle(
                                        fontSize:
                                            22,
                                        fontWeight:
                                            FontWeight.bold,
                                        color:
                                            Color(
                                          0xFFFF6B35,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}