# Flutter الدرس 5 — Layout II · التخطيط التاني

المشروع ده هو نهاية الدرس الخامس: `Container` (مقاس، خلفية، حدود، زوايا، ظل)، والفرق بين `Padding` و `margin`، وأشكال `EdgeInsets`، و `Stack` + `Positioned` للتراكب، و `SafeArea` للنوتش.

صفحة الدرس على الموقع: https://mobile-app-a-to-z.pages.dev/flutter-5/
القناة على يوتيوب: https://www.youtube.com/@MobileAppAtoZ

## اللي في المشروع

```
lib/
├── main.dart                    التطبيق
├── screens/home_page.dart       Scaffold -> SafeArea -> Padding -> ListView
└── widgets/product_card.dart    حل التاسك: Container + Stack + Positioned badge
assets/images/product.png        صورة المنتج (ملف محلي)
```

- الكارت: `Container` بـ `padding: EdgeInsets.all(16)`، خلفية بيضا، `borderRadius: 16`، وظل خفيف.
- الصورة جوه `ClipRRect` بـ `borderRadius` زي الكارت، وعليها شارة **New** في الركن بـ `Stack` + `Positioned(top: 8, right: 8)`.
- الشاشة كلها ملفوفة في `SafeArea` جوه الـ `body`، فمفيش نص تحت النوتش ولا شارة مقطوعة.

## المتطلبات

- Flutter SDK (Flutter 3.50.2 / Dart 3.14.2).
- Chrome للتشغيل من غير محاكي.

## التشغيل

```bash
flutter pub get
flutter run -d chrome
```

الاختبار والبناء:

```bash
flutter test
flutter build web
```

## جرّب بنفسك (تاسك الدرس)

1. اعمل كارت جوه `Container`: خلفية، زوايا مدورة، ظل خفيف، و padding ستاشر.
2. حط صورة جوه الكارت، وعليها شارة (badge) في الركن بـ `Stack` و `Positioned`.
3. لف الشاشة كلها في `SafeArea` جوه `body`.
4. جرّب على جهاز أو محاكي بنوتش، وتأكد إن مفيش نص تحت النوتش ولا شارة مقطوعة.
5. لو الشارة مقصودة تطلع بره الحدود، استخدم `clipBehavior: Clip.none` وفسّر ليه.

## ملاحظات

- الدرس بيعرض `Image.network`، والمشروع هنا بيستخدم صورة محلية (`assets/images/product.png`) عشان يشتغل من غير إنترنت ومن غير ما يعتمد على لينك خارجي. الشكل والكود نفسه.
- `Container` للشكل (لون، حدود، زوايا)، و `SizedBox` أخف لما تكون محتاج مقاس أو فراغ بس.
- `SafeArea` مش بديل عن `AppBar`: الـ `AppBar` بتاخد مساحتها بنفسها.
- واجهة المشروع بالإنجليزي زي كود الدرس. العربي و RTL في الدرس 6.

## النسخة والاستيراد

- المشروع اتعمل واتجرب على **Flutter 3.50.2** و **Dart 3.14.2** (`flutter analyze` و `flutter test` و `flutter build web` كلهم نضاف).
- الاستيراد هنا `package:material_ui/material_ui.dart`، وده اللي `flutter create` بيولّده في Flutter 3.50 (اتفصل عن `package:flutter/material.dart` اللي بقى deprecated).
- لو نسخة فلتر عندك أقدم (قبل 3.47) استبدل الاستيراد بـ `package:flutter/material.dart`، وشيل `material_ui` من `pubspec.yaml`.
