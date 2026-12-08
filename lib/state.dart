import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';
import 'models.dart';

/// Бүх апп-ын төлөв: нэвтрэлт, сагс, захиалга.
/// Одоогоор өгөгдлийг төхөөрөмж дээр (SharedPreferences) хадгална.
/// Бодит backend (REST/Firebase) холбохдоо доорх register/login/placeOrder
/// функцүүдийг API дуудлагаар солино.
class AppState extends ChangeNotifier {
  late SharedPreferences _p;
  bool ready = false;
  List<UserAccount> _users = [];
  UserAccount? user;
  final Map<String, int> cart = {};
  List<OrderRecord> orders = [];

  static const deliveryFee = 15000;

  Future<void> init() async {
    _p = await SharedPreferences.getInstance();
    _users = (jsonDecode(_p.getString('users') ?? '[]') as List)
        .map((e) => UserAccount.fromJson(e))
        .toList();
    final cur = _p.getString('current');
    for (final u in _users) {
      if (u.email == cur) user = u;
    }
    if (user != null) _loadUserData();
    ready = true;
    notifyListeners();
  }

  String _hash(String pw) => sha256.convert(utf8.encode('bagaj:$pw')).toString();

  // ---------- Бүртгэл / Нэвтрэлт ----------
  String? register(String name, String phone, String email, String pw) {
    email = email.trim().toLowerCase();
    phone = phone.trim();
    if (_users.any((u) => u.email == email)) return 'Энэ имэйл бүртгэлтэй байна';
    if (_users.any((u) => u.phone == phone)) return 'Энэ утасны дугаар бүртгэлтэй байна';
    final u = UserAccount(name.trim(), phone, email, _hash(pw));
    _users.add(u);
    _p.setString('users', jsonEncode(_users.map((e) => e.toJson()).toList()));
    _signIn(u);
    return null;
  }

  String? login(String id, String pw) {
    id = id.trim().toLowerCase();
    for (final u in _users) {
      if ((u.email == id || u.phone == id) && u.passHash == _hash(pw)) {
        _signIn(u);
        return null;
      }
    }
    return 'Имэйл/утас эсвэл нууц үг буруу байна';
  }

  void _signIn(UserAccount u) {
    user = u;
    _p.setString('current', u.email);
    _loadUserData();
    notifyListeners();
  }

  void logout() {
    user = null;
    cart.clear();
    orders = [];
    _p.remove('current');
    notifyListeners();
  }

  void _loadUserData() {
    cart.clear();
    final c = jsonDecode(_p.getString('cart_${user!.email}') ?? '{}') as Map<String, dynamic>;
    c.forEach((k, v) => cart[k] = v as int);
    orders = (jsonDecode(_p.getString('orders_${user!.email}') ?? '[]') as List)
        .map((e) => OrderRecord.fromJson(e))
        .toList();
  }

  // ---------- Сагс ----------
  int get cartCount => cart.values.fold(0, (a, b) => a + b);

  int get subtotal {
    var t = 0;
    cart.forEach((id, q) => t += (productById(id)?.price ?? 0) * q);
    return t;
  }

  void _saveCart() {
    _p.setString('cart_${user!.email}', jsonEncode(cart));
    notifyListeners();
  }

  void addToCart(Product p, [int qty = 1]) {
    cart[p.id] = (cart[p.id] ?? 0) + qty;
    _saveCart();
  }

  void setQty(String id, int qty) {
    if (qty <= 0) {
      cart.remove(id);
    } else {
      cart[id] = qty;
    }
    _saveCart();
  }

  // ---------- Захиалга ----------
  OrderRecord placeOrder({
    required String address,
    required String phone,
    required String delivery,
    required String payment,
    required String note,
  }) {
    final lines = cart.entries.map((e) {
      final p = productById(e.key)!;
      return OrderLine(p.id, p.name, p.price, e.value);
    }).toList();
    final o = OrderRecord(
      id: 'ЧПМ-${DateTime.now().millisecondsSinceEpoch % 1000000}',
      date: DateTime.now(),
      lines: lines,
      subtotal: subtotal,
      fee: delivery == 'Хүргэлт' ? deliveryFee : 0,
      address: address,
      phone: phone,
      delivery: delivery,
      payment: payment,
      note: note,
    );
    orders.insert(0, o);
    _p.setString('orders_${user!.email}', jsonEncode(orders.map((e) => e.toJson()).toList()));
    cart.clear();
    _saveCart();
    return o;
  }
}
