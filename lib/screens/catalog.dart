import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data.dart';
import '../models.dart';
import '../state.dart';

class CatalogView extends StatefulWidget {
  final String? brandId;
  const CatalogView({super.key, this.brandId});
  @override
  State<CatalogView> createState() => _CatalogViewState();
}

class _CatalogViewState extends State<CatalogView> {
  String q = '';
  String? brand;

  @override
  void initState() {
    super.initState();
    brand = widget.brandId;
  }

  @override
  Widget build(BuildContext context) {
    final list = products.where((p) {
      if (brand != null && p.brandId != brand) return false;
      final s = q.toLowerCase();
      return s.isEmpty ||
          p.name.toLowerCase().contains(s) ||
          p.sku.toLowerCase().contains(s);
    }).toList();
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: TextField(
          decoration: const InputDecoration(
              hintText: 'Бүтээгдэхүүн, код хайх',
              prefixIcon: Icon(Icons.search)),
          onChanged: (v) => setState(() => q = v),
        ),
      ),
      if (widget.brandId == null)
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              Padding(
                padding: const EdgeInsets.all(4),
                child: ChoiceChip(
                    label: const Text('Бүгд'),
                    selected: brand == null,
                    onSelected: (_) => setState(() => brand = null)),
              ),
              for (final b in brands)
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: ChoiceChip(
                      label: Text(b.name),
                      selected: brand == b.id,
                      onSelected: (_) => setState(() => brand = b.id)),
                ),
            ],
          ),
        ),
      Expanded(
        child: list.isEmpty
            ? const Center(child: Text('Бүтээгдэхүүн олдсонгүй'))
            : GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: list.length,
                itemBuilder: (_, i) => ProductCard(list[i]),
              ),
      ),
    ]);
  }
}

class ProductCard extends StatelessWidget {
  final Product p;
  const ProductCard(this.p, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final b = brandById(p.brandId);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => ProductPage(p))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Container(
              width: double.infinity,
              color: cs.surfaceContainerHighest,
              child: p.imageAsset == null
                  ? Icon(b.icon, size: 48, color: cs.primary)
                  : Padding(
                      padding: const EdgeInsets.all(8),
                      child: Image.asset(
                        p.imageAsset!,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) =>
                            Icon(b.icon, size: 48, color: cs.primary),
                      ),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(b.name, style: TextStyle(fontSize: 11, color: cs.primary)),
              Text(p.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Row(children: [
                Expanded(
                    child: Text(fmt(p.price),
                        style: const TextStyle(fontWeight: FontWeight.bold))),
                InkResponse(
                  onTap: () {
                    context.read<AppState>().addToCart(p);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(const SnackBar(
                          content: Text('Сагсанд нэмэгдлээ'),
                          duration: Duration(seconds: 1)));
                  },
                  child: Icon(Icons.add_shopping_cart, color: cs.primary),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class ProductPage extends StatefulWidget {
  final Product p;
  const ProductPage(this.p, {super.key});
  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    final b = brandById(p.brandId);
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(b.name)),
      body: ListView(children: [
        Container(
          height: 220,
          color: cs.surfaceContainerHighest,
          child: p.imageAsset == null
              ? Icon(b.icon, size: 96, color: cs.primary)
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Image.asset(
                    p.imageAsset!,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        Icon(b.icon, size: 96, color: cs.primary),
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text('${b.category} • Код: ${p.sku}'),
            const SizedBox(height: 12),
            Text(fmt(p.price),
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(p.desc),
          ]),
        ),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            IconButton.outlined(
                onPressed: qty > 1 ? () => setState(() => qty--) : null,
                icon: const Icon(Icons.remove)),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text('$qty', style: const TextStyle(fontSize: 18))),
            IconButton.outlined(
                onPressed: () => setState(() => qty++),
                icon: const Icon(Icons.add)),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: () {
                  context.read<AppState>().addToCart(p, qty);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Сагсанд нэмэгдлээ')));
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Сагсанд нэмэх'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
