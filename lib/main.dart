import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const FinanceiroApp());
}

class FinanceiroApp extends StatelessWidget {
  const FinanceiroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Financeiro',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedTab = 0;
  bool empresarial = false;

  final List<String> titles = [
    'Dashboard',
    'Entradas',
    'Saídas',
    'Dívidas fixas',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF202023),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        accountButton('Pessoal', false),
                        accountButton('Empresarial', true),
                      ],
                    ),
                  ),
                  if (selectedTab == 0)
                    const CircleAvatar(
                      radius: 21,
                      backgroundColor: Color(0xFF303034),
                      child: Icon(Icons.person_outline),
                    ),
                ],
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: selectedTab,
                children: [
                  dashboard(),
                  transactionPage('Entradas', Colors.green),
                  transactionPage('Saídas', Colors.red),
                  transactionPage('Dívidas fixas', Colors.blue),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(12, 8, 12, 10),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF202023),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              navItem(Icons.grid_view_rounded, 'Início', 0),
              navItem(Icons.arrow_downward_rounded, 'Entradas', 1),
              navItem(Icons.arrow_upward_rounded, 'Saídas', 2),
              navItem(Icons.receipt_long_rounded, 'Dívidas', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget accountButton(String title, bool isBusiness) {
    final selected = empresarial == isBusiness;

    return GestureDetector(
      onTap: () => setState(() => empresarial = isBusiness),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF414146) : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white60,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String label, int index) {
    final selected = selectedTab == index;

    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: SizedBox(
        width: 75,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 25,
              color: selected ? Colors.white : Colors.white54,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: selected ? Colors.white : Colors.white54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            empresarial ? 'Finanças empresariais' : 'Minhas finanças',
            style: const TextStyle(color: Colors.white60, fontSize: 15),
          ),
          const SizedBox(height: 10),
          const Text(
            'R\$ 0,00',
            style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          const Text(
            'Resumo financeiro',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: summaryCard('Entradas', 'R\$ 0,00', Colors.green),
              ),
              const SizedBox(width: 12),
              Expanded(child: summaryCard('Saídas', 'R\$ 0,00', Colors.red)),
            ],
          ),
          const SizedBox(height: 15),
          summaryCard(
            'Dívidas fixas',
            'R\$ 0,00',
            Colors.blue,
            fullWidth: true,
          ),
        ],
      ),
    );
  }

  Widget transactionPage(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          summaryCard('Total de $title', 'R\$ 0,00', color, fullWidth: true),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Nenhum registro cadastrado',
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }

  Widget summaryCard(
    String title,
    String value,
    Color color, {
    bool fullWidth = false,
  }) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(21),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white60, fontSize: 14),
          ),
          const SizedBox(height: 17),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
