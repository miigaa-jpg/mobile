# ЧПМ Багаж – Flutter апп (bagaj.mn загвар)

Онцлог: бүртгүүлэх / нэвтрэх, үйлдвэр (brand) болон каталог, хайлт, сагс,
захиалга + хүргэлт / очиж авах, захиалгын түүх, профайл.

## Ажиллуулах
```bash
flutter create . --org mn.bagaj --project-name bagaj_app   # android/ios фолдер үүсгэнэ
flutter pub get
flutter run
```
(`flutter create .` нь одоо байгаа lib/ болон pubspec.yaml-ийг дарахгүй.
Хэрэв pubspec.yaml дарагдвал dependencies-ээ дахин нэмнэ: provider, shared_preferences, crypto.)

## Анхаарах зүйл
- Бүтээгдэхүүн, үнэ нь ЖИШЭЭ өгөгдөл (lib/data.dart). Бодит каталогоо API-аар холбоно.
- Бүртгэл, захиалга одоогоор төхөөрөмж дээр хадгалагдана (lib/state.dart).
  Бодит ажиллагаанд backend (REST / Firebase / Supabase) шаардлагатай.
  register/login/placeOrder функцүүдийг API дуудлагаар солино.
- QPay нь одоогоор сонголт төдий; бодит төлбөр холбоогүй.

## Web хувилбар

App-ийг браузераар нээх: [https://miigaa-jpg.github.io/mobile/](https://miigaa-jpg.github.io/mobile/)

QR кодыг утасны камераар уншуулж app-ийг нээнэ:

![Bagaj app web QR код](docs/bagaj-web-qr.png)