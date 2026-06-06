import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import '../widgets/menu_card.dart';
import 'nota_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  Map<String, int> cart = {};

  void tambahPesanan(String nama) {
    setState(() {
      cart[nama] = (cart[nama] ?? 0) + 1;
    });
  }

  void kurangPesanan(String nama) {
    setState(() {
      if (!cart.containsKey(nama)) return;

      if (cart[nama]! > 1) {
        cart[nama] = cart[nama]! - 1;
      } else {
        cart.remove(nama);
      }
    });
  }

  int get totalItem {
    return cart.values.fold(0, (a, b) => a + b);
  }

  void lanjutKeNota() {
    if (cart.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotaPage(cart: cart),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F1),
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 7,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      children: [
                        const Text(
                          "🍜",
                          style: TextStyle(
                            fontSize: 40,
                          ),
                        ),

                        const SizedBox(width: 16),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Sakuraba Ramen",
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 4),

                              Text(
                                "Pilih menu favorit Anda",
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: GridView.builder(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        mainAxisExtent: 380,
                      ),
                      itemCount: menuData.length,
                      itemBuilder:
                          (context, index) {
                        final item =
                            menuData[index];

                        return MenuCard(
                          item: item,
                          onTap: () =>
                              tambahPesanan(
                            item.nama,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: 340,
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withValues(
                      alpha: 0.08,
                    ),
                    blurRadius: 25,
                    offset:
                        const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(24),
                    decoration:
                        const BoxDecoration(
                      color:
                          Color(0xFFFF6B35),
                      borderRadius:
                          BorderRadius.vertical(
                        top: Radius.circular(
                          28,
                        ),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.shopping_cart,
                          color:
                              Colors.white,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "Pesanan Anda",
                          style:
                              TextStyle(
                            color:
                                Colors.white,
                            fontSize:
                                22,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: cart.isEmpty
                        ? const Center(
                            child: Text(
                              "Belum ada pesanan",
                              style:
                                  TextStyle(
                                color:
                                    Colors.black45,
                                fontSize:
                                    18,
                              ),
                            ),
                          )
                        : ListView(
                            padding:
                                const EdgeInsets
                                    .all(
                              20,
                            ),
                            children: cart
                                .entries
                                .map(
                                  (e) {
                                    return Container(
                                      margin:
                                          const EdgeInsets
                                              .only(
                                        bottom:
                                            12,
                                      ),
                                      padding:
                                          const EdgeInsets
                                              .all(
                                        16,
                                      ),
                                      decoration:
                                          BoxDecoration(
                                        color:
                                            const Color(
                                          0xFFFFF5EE,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(
                                          16,
                                        ),
                                      ),
                                      child:
                                          Row(
                                        children: [
                                          Expanded(
                                            child:
                                                Text(
                                              e.key,
                                              style:
                                                  const TextStyle(
                                                fontWeight:
                                                    FontWeight.w600,
                                              ),
                                            ),
                                          ),

                                          IconButton(
                                            onPressed:
                                                () =>
                                                    kurangPesanan(
                                              e.key,
                                            ),
                                            icon:
                                                const Icon(
                                              Icons.remove_circle,
                                            ),
                                          ),

                                          Text(
                                            e.value
                                                .toString(),
                                            style:
                                                const TextStyle(
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),

                                          IconButton(
                                            onPressed:
                                                () =>
                                                    tambahPesanan(
                                              e.key,
                                            ),
                                            icon:
                                                const Icon(
                                              Icons.add_circle,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                )
                                .toList(),
                          ),
                  ),

                  Container(
                    padding:
                        const EdgeInsets.all(
                      20,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Text(
                              "Total Item",
                              style:
                                  TextStyle(
                                fontSize:
                                    16,
                              ),
                            ),

                            const Spacer(),

                            Text(
                              "$totalItem",
                              style:
                                  const TextStyle(
                                fontSize:
                                    24,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        SizedBox(
                          width:
                              double.infinity,
                          height: 60,
                          child:
                              ElevatedButton(
                            onPressed:
                                cart.isEmpty
                                    ? null
                                    : lanjutKeNota,
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(
                                0xFFFF6B35,
                              ),
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                  18,
                                ),
                              ),
                            ),
                            child:
                                const Text(
                              "Lanjut ke Pembayaran",
                              style:
                                  TextStyle(
                                fontSize:
                                    18,
                                fontWeight:
                                    FontWeight
                                        .bold,
                                color:
                                    Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}