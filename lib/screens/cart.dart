import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data.dart';
import '../models.dart';
import '../state.dart';

class CartPage extends StatelessWidget {
  final VoidCallback onOrdered;
  const CartPage({super.key, required this.onOrdered});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final items = s.cart.entries.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Сагс')),
      body: items.isEmpty
          ? const Center(child: Text('Сагс хоосон байна'))
          : ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final p = productById(items[i].key)!;
                final q = items[i].value;
                return ListTile(
                  leading: CircleAvatar(child: Icon(brandById(p.brandId).icon)),
                  title: Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                  subtitle: Text('${fmt(p.price)} × $q = ${fmt(p.price * q)}'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => s.setQty(p.id, q - 1)),
                    Text('$q'),
                    IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => s.setQty(p.id, q + 1)),
                  ]),
                );
              },
            ),
      bottomNavigationBar: items.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(children: [
                  Expanded(
                    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Дүн'),
                      Text(fmt(s.subtotal), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ]),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CheckoutPage(onOrdered: onOrdered)),
                    ),
                    child: const Text('Захиалах'),
                  ),
                ]),
              ),
            ),
    );
  }
}

class CheckoutPage extends StatefulWidget {
  final VoidCallback onOrdered;
  const CheckoutPage({super.key, required this.onOrdered});
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _form = GlobalKey<FormState>();
  String delivery = 'Хүргэлт';
  String payment = 'Бэлнээр';
  late final TextEditingController phone;
  final address = TextEditingController(), note = TextEditingController();

  @override
  void initState() {
    super.initState();
    phone = TextEditingController(text: context.read<AppState>().user?.phone ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final fee = delivery == 'Хүргэлт' ? AppState.deliveryFee : 0;
    return Scaffold(
      appBar: AppBar(title: const Text('Захиалга баталгаажуулах')),
      body: Form(
        key: _form,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          const Text('Авах хэлбэр', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Хүргэлт', label: Text('Хүргэлт'), icon: Icon(Icons.local_shipping)),
              ButtonSegment(value: 'Очиж авах', label: Text('Очиж авах'), icon: Icon(Icons.store)),
            ],
            selected: {delivery},
            onSelectionChanged: (v) => setState(() => delivery = v.first),
          ),
          const SizedBox(height: 16),
          if (delivery == 'Хүргэлт')
            TextFormField(
              controller: address,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Хүргэлтийн хаяг', prefixIcon: Icon(Icons.place)),
              validator: (v) => (v == null || v.trim().length < 5) ? 'Хаягаа дэлгэрэнгүй бичнэ үү' : null,
            )
          else
            Text('Очиж авах хаяг: ${companyInfo.address}'),
          const SizedBox(height: 12),
          TextFormField(
            controller: phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Холбоо барих утас', prefixIcon: Icon(Icons.phone)),
            validator: (v) => (v == null || v.trim().length < 8) ? 'Утасны дугаар оруулна уу' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: note,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'Нэмэлт тайлбар (заавал биш)', prefixIcon: Icon(Icons.notes)),
          ),
          const SizedBox(height: 16),
          const Text('Төлбөрийн хэлбэр', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [
            for (final m in ['Бэлнээр', 'Шилжүүлэг', 'QPay'])
              ChoiceChip(label: Text(m), selected: payment == m, onSelected: (_) => setState(() => payment = m)),
          ]),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [
                _sum('Бүтээгдэхүүн (${s.cartCount} ш)', fmt(s.subtotal)),
                _sum('Хүргэлт', fee == 0 ? 'Үнэгүй' : fmt(fee)),
                const Divider(),
                _sum('Нийт', fmt(s.subtotal + fee), bold: true),
              ]),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: () {
                if (!_form.currentState!.validate()) return;
                final o = s.placeOrder(
                  address: delivery == 'Хүргэлт' ? address.text.trim() : companyInfo.address,
                  phone: phone.text.trim(),
                  delivery: delivery,
                  payment: payment,
                  note: note.text.trim(),
                );
                Navigator.pop(context);
                widget.onOrdered();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Захиалга амжилттай: ${o.id}')));
              },
              child: const Text('Захиалга илгээх'),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _sum(String a, String b, {bool bold = false}) {
    final st = TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal, fontSize: bold ? 18 : 14);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(a, style: st), Text(b, style: st)]),
    );
  }
}
