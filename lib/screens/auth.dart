import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  bool isLogin = true, hide = true;
  final name = TextEditingController(),
      phone = TextEditingController(),
      email = TextEditingController(),
      id = TextEditingController(),
      pw = TextEditingController(),
      pw2 = TextEditingController();

  String? _req(String? v) => (v == null || v.trim().isEmpty) ? 'Заавал бөглөнө' : null;

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final s = context.read<AppState>();
    final err = isLogin
        ? s.login(id.text, pw.text)
        : s.register(name.text, phone.text, email.text, pw.text);
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _form,
                child: Column(children: [
                  Icon(Icons.handyman, size: 64, color: cs.primary),
                  const SizedBox(height: 8),
                  Text('ЧПМ Багаж',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const Text('Сайн багаж ажлын талыг хийнэ!'),
                  const SizedBox(height: 24),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: true, label: Text('Нэвтрэх')),
                      ButtonSegment(value: false, label: Text('Бүртгүүлэх')),
                    ],
                    selected: {isLogin},
                    onSelectionChanged: (v) => setState(() => isLogin = v.first),
                  ),
                  const SizedBox(height: 16),
                  if (isLogin)
                    TextFormField(
                      controller: id,
                      decoration: const InputDecoration(labelText: 'Имэйл эсвэл утас', prefixIcon: Icon(Icons.person)),
                      validator: _req,
                    )
                  else ...[
                    TextFormField(
                      controller: name,
                      decoration: const InputDecoration(labelText: 'Нэр', prefixIcon: Icon(Icons.badge)),
                      validator: _req,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: phone,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(labelText: 'Утасны дугаар', prefixIcon: Icon(Icons.phone)),
                      validator: (v) => (v == null || v.trim().length < 8) ? '8 оронтой дугаар оруулна уу' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: 'Имэйл', prefixIcon: Icon(Icons.email)),
                      validator: (v) => (v == null || !v.contains('@')) ? 'Зөв имэйл оруулна уу' : null,
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: pw,
                    obscureText: hide,
                    decoration: InputDecoration(
                      labelText: 'Нууц үг',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(hide ? Icons.visibility : Icons.visibility_off),
                        onPressed: () => setState(() => hide = !hide),
                      ),
                    ),
                    validator: (v) => (v == null || v.length < 6) ? 'Хамгийн багадаа 6 тэмдэгт' : null,
                  ),
                  if (!isLogin) ...[
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: pw2,
                      obscureText: hide,
                      decoration: const InputDecoration(labelText: 'Нууц үг давтах', prefixIcon: Icon(Icons.lock_outline)),
                      validator: (v) => v != pw.text ? 'Нууц үг таарахгүй байна' : null,
                    ),
                  ],
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(onPressed: _submit, child: Text(isLogin ? 'Нэвтрэх' : 'Бүртгүүлэх')),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
