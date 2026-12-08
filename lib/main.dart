import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/auth.dart';
import 'screens/shell.dart';
import 'state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(
    create: (_) => AppState()..init(),
    child: const BagajApp(),
  ));
}

class BagajApp extends StatelessWidget {
  const BagajApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ЧПМ Багаж',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
        inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
      ),
      home: Consumer<AppState>(builder: (_, s, __) {
        if (!s.ready) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return s.user == null ? const AuthScreen() : const Shell();
      }),
    );
  }
}
