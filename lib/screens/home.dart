import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data.dart';
import '../state.dart';
import 'catalog.dart';

class HomePage extends StatelessWidget {
  final void Function(int) onGoto;
  const HomePage({super.key, required this.onGoto});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final user = context.watch<AppState>().user;
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Image.asset('assets/images/bagaj-logo.png', height: 30),
          const SizedBox(width: 8),
          const Text('Багаж'),
        ]),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/bagaj-home-banner.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.48),
                  BlendMode.darken,
                ),
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: SizedBox(
              height: 220,
              width: double.infinity,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Сайн уу${user?.name == null ? '' : ', ${user!.name}'}!',
                  style: TextStyle(
                    color: cs.onPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Албан ёсны брэндүүд',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          SizedBox(
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _brandPromo(context, 'assets/images/metabo-promo.png', 'METABO',
                    'metabo'),
                _brandPromo(context, 'assets/images/mitutoyo-promo.png',
                    'MITUTOYO', 'mitutoyo'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Үйлдвэрүүд', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width >= 1100
                ? 4
                : MediaQuery.sizeOf(context).width >= 650
                    ? 3
                    : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: MediaQuery.sizeOf(context).width >= 1100
                ? 2.25
                : MediaQuery.sizeOf(context).width >= 650
                    ? 1.85
                    : 1.5,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [
              for (final b in brands)
                Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Scaffold(
                          appBar: AppBar(title: Text(b.name)),
                          body: CatalogView(brandId: b.id),
                        ),
                      ),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (b.imageAsset != null)
                          Image.asset(
                            b.imageAsset!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                Container(color: cs.surfaceContainerHighest),
                          )
                        else
                          Container(color: cs.surfaceContainerHighest),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0xC9000000)],
                              stops: [0.25, 1],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Row(
                              children: [
                                Icon(b.icon, color: Colors.white, size: 22),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        b.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        b.category,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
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
            ],
          ),
          const SizedBox(height: 20),
          Text('Онцлох бүтээгдэхүүн',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          SizedBox(
            height: 230,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final p in products.take(8))
                  SizedBox(
                      width: 160,
                      child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ProductCard(p))),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Холбоо барих',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    _row(Icons.place, companyInfo.address),
                    _row(Icons.phone, companyInfo.phones),
                    _row(Icons.schedule, companyInfo.hours),
                    _row(Icons.email, companyInfo.email),
                  ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(IconData i, String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(i, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(t)),
        ]),
      );

  Widget _brandPromo(
          BuildContext context, String image, String name, String brandId) =>
      Padding(
        padding: const EdgeInsets.only(right: 10),
        child: SizedBox(
          width: 260,
          child: Card(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
            child: InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Scaffold(
                    appBar: AppBar(title: Text(name)),
                    body: CatalogView(brandId: brandId),
                  ),
                ),
              ),
              child: Image.asset(image, fit: BoxFit.cover, width: 260),
            ),
          ),
        ),
      );
}
