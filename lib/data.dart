import 'package:flutter/material.dart';
import 'models.dart';

// bagaj.mn дээрх үйлдвэрүүд
const brands = <Brand>[
  Brand('gedore', 'GEDORE', 'Гар багаж', Icons.build,
      imageAsset: 'assets/images/gedore-hero.jpg'),
  Brand('metabo', 'METABO', 'Цахилгаан багаж', Icons.electric_bolt,
      imageAsset: 'assets/images/metabo-promo.png'),
  Brand('mato', 'MATO', 'Тосолгооны хэрэгсэл', Icons.oil_barrel,
      imageAsset: 'assets/images/mato-hand-pump.jpg'),
  Brand('zmm', 'ZMM BULGARIA', 'Токарийн суурь машин',
      Icons.precision_manufacturing,
      imageAsset: 'assets/images/zmm-lathe-4200.jpg'),
  Brand('guhring', 'GUHRING', 'Өрөм мечки', Icons.hardware,
      imageAsset: 'assets/images/guhring.jpg'),
  Brand('pramet', 'DORMERPRAMET', 'Токарийн хутга', Icons.content_cut,
      imageAsset: 'assets/images/pramet-insert.png'),
  Brand('mitutoyo', 'MITUTOYO', 'Хэмжих багаж', Icons.straighten,
      imageAsset: 'assets/images/mitutoyo-instrument.png'),
  Brand('greenpin', 'GREENPIN', 'Өргөх хэрэгсэл', Icons.construction,
      imageAsset: 'assets/images/greenpin-chain.jpg'),
  Brand('spanset', 'SPANSET', 'Даавуун слинг, татлага', Icons.link,
      imageAsset: 'assets/images/spanset-lifting.jpg'),
  Brand('ac', 'AC HYDRAULIC', 'Өргөх домкрат', Icons.vertical_align_top,
      imageAsset: 'assets/images/ac-hydraulic-jack.jpg'),
];

// АНХААРУУЛГА: доорх бүтээгдэхүүн, үнэ нь ЖИШЭЭ өгөгдөл. Бодит API-тайгаа холбоно.
const products = <Product>[
  Product('p1', 'gedore', 'Түлхүүрийн иж бүрдэл 25 ширхэг', 'GD-2005', 890000,
      'Өндөр чанартай хром-ванадий гар түлхүүрийн иж бүрдэл.',
      imageAsset: 'assets/images/gedore-spanner.png'),
  Product('p2', 'gedore', 'Буцах доргилтгүй алх Ø40 мм', 'GD-8600', 265000,
      'Буцах доргилтгүй, үйлдвэрийн хэрэглээнд зориулсан алх.',
      imageAsset: 'assets/images/gedore-hammer-post.jpg'),
  Product('p3', 'metabo', 'Цэнэглэдэг өрөм-шурагдагч 18V', 'MB-BS18', 720000,
      'Хүчирхэг 18V батерейт өрөм-шурагдагч.',
      imageAsset: 'assets/images/metabo-battery-drill.jpg'),
  Product('p4', 'metabo', 'Өнцөгт өнгөлгөө 125 мм', 'MB-W9', 410000,
      'Металл зүсэх, өнгөлөх 900 Вт өнцөгт өнгөлгөө.',
      imageAsset: 'assets/images/metabo-grinder.png'),
  Product('p5', 'mato', 'Тосолгооны гар шахуурга', 'MT-GP400', 185000,
      'Тослогоо шахах гар шахуурга, 400 гр.',
      imageAsset: 'assets/images/mato-hand-pump.jpg'),
  Product('p6', 'mato', 'Тосны хуудас шугам иж бүрдэл', 'MT-OL10', 135000,
      'Тосолгооны хоолой, холбох хэрэгсэл бүхий иж бүрдэл.',
      imageAsset: 'assets/images/mato-oil-line.jpg'),
  Product('p7', 'zmm', 'Токарийн суурь машин SV18', 'ZMM-SV18', 24500000,
      'Металл боловсруулах токарийн суурь машин.',
      imageAsset: 'assets/images/zmm-lathe-4200.jpg'),
  Product('p8', 'zmm', 'Токарийн машины патрон 3 хавчаартай', 'ZMM-CH3',
      1250000, '3 хавчаартай өөрөө төвлөрөгч патрон.',
      imageAsset: 'assets/images/zmm-lathe-2054.jpg'),
  Product('p9', 'guhring', 'HSS өрөмний иж бүрдэл 19 ш', 'GH-HSS19', 320000,
      '1-10 мм HSS өрөмний иж бүрдэл.',
      imageAsset: 'assets/images/guhring.jpg'),
  Product('p10', 'guhring', 'Карбид нунтаг мечки Ø12', 'GH-EM12', 98000,
      'Өндөр хурдны карбид нунтаг мечки.',
      imageAsset: 'assets/images/guhring.jpg'),
  Product('p11', 'pramet', 'Токарийн хутганы ирмэг CNMG', 'PR-CNMG', 42000,
      'Гангийн боловсруулалтад зориулсан солигдох ирмэг.',
      imageAsset: 'assets/images/pramet-insert.png'),
  Product('p12', 'pramet', 'Токарийн хутга барих SCLCR', 'PR-SCLCR', 175000,
      'Гадна эргүүлэх хутга барих.',
      imageAsset: 'assets/images/pramet-insert.png'),
  Product('p13', 'mitutoyo', 'Дижитал штангенциркуль 150 мм', 'MI-500', 450000,
      'ЖЖ 0.01 мм нарийвчлалтай дижитал штангенциркуль.',
      imageAsset: 'assets/images/mitutoyo-instrument.png'),
  Product('p14', 'mitutoyo', 'Микрометр 0-25 мм', 'MI-103', 380000,
      'Гаднах хэмжлийн микрометр.',
      imageAsset: 'assets/images/mitutoyo-instrument.png'),
  Product('p15', 'greenpin', 'Өргөх гинж 2 тн, 2 м', 'GP-CH2', 560000,
      'Зэрэглэл 80 гинжин слинг.',
      imageAsset: 'assets/images/greenpin-chain.jpg'),
  Product('p16', 'greenpin', 'Шеклер 4.75 тн', 'GP-SH5', 65000,
      'Галванжуулсан өргөх шеклер.',
      imageAsset: 'assets/images/greenpin-fittings.jpg'),
  Product('p17', 'spanset', 'Даавуун слинг 2 тн, 3 м', 'SP-WS2', 95000,
      'Хавтгай даавуун өргөх слинг.',
      imageAsset: 'assets/images/spanset-lifting.jpg'),
  Product('p18', 'spanset', 'Ачаа татлага 5 м', 'SP-LS5', 78000,
      'Ачаа бэхлэх татлага, ратчет бүхий.',
      imageAsset: 'assets/images/spanset-load-control.jpg'),
  Product('p19', 'ac', 'Гидравлик домкрат 10 тн', 'AC-J10', 890000,
      'Гидравлик өргөх домкрат, 10 тонн.',
      imageAsset: 'assets/images/ac-hydraulic-jack.jpg'),
  Product('p20', 'ac', 'Гидравлик домкрат 20 тн', 'AC-J20', 1450000,
      'Гидравлик өргөх домкрат, 20 тонн.',
      imageAsset: 'assets/images/ac-hydraulic-jack.jpg'),
];

Product? productById(String id) {
  for (final p in products) {
    if (p.id == id) return p;
  }
  return null;
}

Brand brandById(String id) => brands.firstWhere((b) => b.id == id);

const companyInfo = (
  name: 'ЧПМ ХХК',
  address:
      'Эрчим хүчний гудамж 9-1, 16103 Улаанбаатар (БГД 20-р хороо, ТЭЦ-4 урд)',
  phones: '70104883, 88103358',
  hours: 'Да-Ба: 07:00 – 16:00',
  email: 'info@bagaj.mn',
);
