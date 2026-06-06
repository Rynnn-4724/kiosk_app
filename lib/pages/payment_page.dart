import 'dart:async';

import 'package:flutter/material.dart';

import '../services/history_service.dart';
import '../widgets/payment_input.dart';
import 'welcome_page.dart';

class PaymentPage extends StatefulWidget {
  final Map<String, int> cart;
  final int total;

  const PaymentPage({
    super.key,
    required this.cart,
    required this.total,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController nomor =
      TextEditingController();

  final TextEditingController pin =
      TextEditingController();

  String? error;

  bool processing = false;
  bool success = false;

  late AnimationController controller;
  late Animation<double> fade;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    fade = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    );

    controller.forward();
  }

  Future<void> prosesBayar() async {
    setState(() {
      error = null;
    });

    if (nomor.text.isEmpty) {
      setState(() {
        error = "Nomor tidak boleh kosong";
      });
      return;
    }

    if (pin.text.length < 4) {
      setState(() {
        error = "PIN minimal 4 digit";
      });
      return;
    }

    setState(() {
      processing = true;
    });

    await Future.delayed(
      const Duration(seconds: 3),
    );

    HistoryService.tambahRiwayat(
      pesanan: widget.cart,
      total: widget.total,
    );

    setState(() {
      processing = false;
      success = true;
    });

    await Future.delayed(
      const Duration(seconds: 4),
    );

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const WelcomePage(),
      ),
      (route) => false,
    );
  }

  Widget buildForm() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            color: const Color(0xFFFFEEE6),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Icon(
            Icons.credit_card,
            size: 80,
            color: Color(0xFFFF6B35),
          ),
        ),

        const SizedBox(height: 24),

        const Text(
          "Pembayaran",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          "Masukkan data pembayaran",
          style: TextStyle(
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 32),

        PaymentInput(
          hint: "Nomor QuicPay",
          icon: Icons.credit_card,
          controller: nomor,
        ),

        const SizedBox(height: 16),

        PaymentInput(
          hint: "PIN",
          icon: Icons.lock,
          controller: pin,
          obscure: true,
        ),

        if (error != null)
          Padding(
            padding: const EdgeInsets.only(
              top: 16,
            ),
            child: Text(
              error!,
              style: const TextStyle(
                color: Colors.red,
              ),
            ),
          ),

        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity,
          height: 65,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  const Color(0xFFFF6B35),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(20),
              ),
            ),
            onPressed: prosesBayar,
            child: const Text(
              "Bayar Sekarang",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildProcessing() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(
          strokeWidth: 6,
        ),

        SizedBox(height: 32),

        Text(
          "Memproses Pembayaran",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 8),

        Text(
          "Mohon tunggu sebentar...",
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget buildSuccess() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 60,
          backgroundColor: Color(0xFFE8FFF0),
          child: Icon(
            Icons.check_circle,
            size: 80,
            color: Colors.green,
          ),
        ),

        SizedBox(height: 28),

        Text(
          "Pembayaran Berhasil",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 8),

        Text(
          "Silakan ambil tiket pesanan Anda",
          style: TextStyle(
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    controller.dispose();
    nomor.dispose();
    pin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFFFF7F1),

      body: FadeTransition(
        opacity: fade,
        child: Center(
          child: Container(
            width: 650,
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                 color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                  ),
              ],
            ),
            child: processing
                ? buildProcessing()
                : success
                    ? buildSuccess()
                    : buildForm(),
          ),
        ),
      ),
    );
  }
} 