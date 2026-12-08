import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state.dart';
import 'cart.dart';
import 'catalog.dart';
import 'home.dart';
import 'orders.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int idx = 0;

  @override
  Widget build(BuildContext context) {
    final count = context.watch<AppState>().cartCount;
    final pages = <Widget>[
      HomePage(onGoto: (i) => setState(() => idx = i)),
      Scaffold(appBar: AppBar(title: const Text('Каталог')), body: const CatalogView()),
      CartPage(onOrdered: () => setState(() => idx = 3)),
      const OrdersPage(),
      const ProfilePage(),
    ];
    return Scaffold(
      body: IndexedStack(index: idx, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: idx,
        onDestinationSelected: (i) => setState(() => idx = i),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Нүүр'),
          const NavigationDestination(icon: Icon(Icons.grid_view), label: 'Каталог'),
          NavigationDestination(
            icon: Badge(label: Text('$count'), isLabelVisible: count > 0, child: const Icon(Icons.shopping_cart_outlined)),
            label: 'Сагс',
          ),
          const NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Захиалга'),
          const NavigationDestination(icon: Icon(Icons.person_outline), label: 'Профайл'),
        ],
      ),
    );
  }
}
