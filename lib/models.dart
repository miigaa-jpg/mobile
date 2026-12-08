import 'package:flutter/material.dart';

String fmt(int v) {
  final s = v.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return '$b₮';
}

class Brand {
  final String id, name, category;
  final IconData icon;
  final String? imageAsset;
  const Brand(this.id, this.name, this.category, this.icon, {this.imageAsset});
}

class Product {
  final String id, brandId, name, sku, desc;
  final int price;
  final String? imageAsset;
  const Product(
      this.id, this.brandId, this.name, this.sku, this.price, this.desc,
      {this.imageAsset});
}

class UserAccount {
  final String name, phone, email, passHash;
  UserAccount(this.name, this.phone, this.email, this.passHash);

  Map<String, dynamic> toJson() =>
      {'name': name, 'phone': phone, 'email': email, 'passHash': passHash};
  factory UserAccount.fromJson(Map<String, dynamic> j) =>
      UserAccount(j['name'], j['phone'], j['email'], j['passHash']);
}

class OrderLine {
  final String productId, name;
  final int price, qty;
  OrderLine(this.productId, this.name, this.price, this.qty);

  Map<String, dynamic> toJson() =>
      {'productId': productId, 'name': name, 'price': price, 'qty': qty};
  factory OrderLine.fromJson(Map<String, dynamic> j) =>
      OrderLine(j['productId'], j['name'], j['price'], j['qty']);
}

class OrderRecord {
  final String id, address, phone, delivery, payment, note, status;
  final DateTime date;
  final List<OrderLine> lines;
  final int subtotal, fee;
  OrderRecord({
    required this.id,
    required this.date,
    required this.lines,
    required this.subtotal,
    required this.fee,
    required this.address,
    required this.phone,
    required this.delivery,
    required this.payment,
    required this.note,
    this.status = 'Шинэ',
  });

  int get total => subtotal + fee;

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'lines': lines.map((e) => e.toJson()).toList(),
        'subtotal': subtotal,
        'fee': fee,
        'address': address,
        'phone': phone,
        'delivery': delivery,
        'payment': payment,
        'note': note,
        'status': status,
      };

  factory OrderRecord.fromJson(Map<String, dynamic> j) => OrderRecord(
        id: j['id'],
        date: DateTime.parse(j['date']),
        lines: (j['lines'] as List).map((e) => OrderLine.fromJson(e)).toList(),
        subtotal: j['subtotal'],
        fee: j['fee'],
        address: j['address'],
        phone: j['phone'],
        delivery: j['delivery'],
        payment: j['payment'],
        note: j['note'],
        status: j['status'],
      );
}
