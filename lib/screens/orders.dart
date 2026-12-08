import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data.dart';
import '../models.dart';
import '../state.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<AppState>().orders;
    return Scaffold(
      appBar: AppBar(title: const Text('Миний захиалга')),
      body: orders.isEmpty
          ? const Center(child: Text('Захиалга алга байна'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (_, i) {
                final o = orders[i];
                final d = o.date;
                final date =
                    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
                return Card(
                  child: ExpansionTile(
                    title: Text(o.id, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('$date • ${fmt(o.total)}'),
                    trailing: Chip(label: Text(o.status)),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final l in o.lines)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(children: [
                            Expanded(child: Text('${l.name} × ${l.qty}')),
                            Text(fmt(l.price * l.qty)),
                          ]),
                        ),
                      const Divider(),
                      Text('${o.delivery}: ${o.address}'),
                      Text('Утас: ${o.phone}'),
                      Text('Төлбөр: ${o.payment}'),
                      if (o.note.isNotEmpty) Text('Тайлбар: ${o.note}'),
                      if (o.fee > 0) Text('Хүргэлтийн төлбөр: ${fmt(o.fee)}'),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final u = s.user!;
    return Scaffold(
      appBar: AppBar(title: const Text('Профайл')),
      body: ListView(children: [
        const SizedBox(height: 16),
        Center(child: CircleAvatar(radius: 36, child: Text(u.name.isEmpty ? '?' : u.name[0].toUpperCase(), style: const TextStyle(fontSize: 28)))),
        const SizedBox(height: 8),
        Center(child: Text(u.name, style: Theme.of(context).textTheme.titleLarge)),
        const SizedBox(height: 16),
        ListTile(leading: const Icon(Icons.phone), title: Text(u.phone)),
        ListTile(leading: const Icon(Icons.email), title: Text(u.email)),
        const Divider(),
        ListTile(leading: const Icon(Icons.business), title: Text(companyInfo.name), subtitle: Text(companyInfo.address)),
        ListTile(leading: const Icon(Icons.phone_in_talk), title: Text(companyInfo.phones), subtitle: Text(companyInfo.hours)),
        ListTile(leading: const Icon(Icons.alternate_email), title: Text(companyInfo.email)),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.logout, color: Colors.red),
          title: const Text('Гарах', style: TextStyle(color: Colors.red)),
          onTap: () => s.logout(),
        ),
      ]),
    );
  }
}
