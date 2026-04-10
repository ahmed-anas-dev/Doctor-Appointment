class HomeModel {
  final String nam; // 
  final String image;
  final String name;
  final String degree;
  final String phone;
  final String des;
  final String strtime;
  final String endtime;
  final int price;

  HomeModel({required this.price,required this.strtime,required this.endtime,required this.des,required this.phone,required this.nam, required this.image,required this.name,required this.degree});

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      price: json["appoint_price"]??0,
      strtime: json["start_time"]??"",
      endtime: json["end_time"]??"",
      des: json["description"]??"",
      phone: json["phone"]??"",
      degree: json["degree"]??"",
      name: json["name"]??"",
      nam: json['specialization'] !=null?(json["specialization"]["name"]??""):"",
      image: json['photo'] ?? "", 
    );
  }
}
// ===============================
// 1) الفرق بين Stateless و Stateful
// ===============================

// StatelessWidget:
// هو ويدجيت لا يحتوي على state قابلة للتغيير.
// الـ UI يظل ثابت بعد البناء إلا إذا أعاد الأب البناء.

// StatefulWidget:
// يحتوي على state قابلة للتغيير.
// عند تغير الـ state باستخدام setState()، يُعاد بناء الـ widget.

// أستخدم Stateless عندما يكون الـ UI ثابت.
// أستخدم Stateful عندما يكون عندي بيانات ديناميكية مثل checkbox أو toggle.


// ===============================
// 2) ما هو مفهوم State في Flutter?
// ===============================

// الـ State هي البيانات التي تؤثر على شكل الـ UI.
// عند تغير الـ state، يقوم Flutter بإعادة بناء الـ widget
// لتعكس البيانات الجديدة.


// ===============================
// 3) الفرق بين setState و Bloc
// ===============================

// setState:
// يستخدم لإدارة state بسيطة ومحلية داخل widget واحدة.

// Bloc:
// يستخدم لإدارة state أوسع وتشمل منطق التطبيق
// مثل استدعاءات API أو تسجيل الدخول أو أكثر من شاشة.


// ===============================
// 4) الفرق بين context.read و context.watch
// ===============================

// context.read<T>()
// يستخدم لاستدعاء وظائف من Cubit/Bloc بدون الاستماع للتغيرات.
// لا يقوم بإعادة بناء الـ widget.

// context.watch<T>()
// يستمع لتغيرات الـ state.
// يعيد بناء الـ widget عند تغير الـ state.


// ===============================
// 5) BlocBuilder vs BlocConsumer
// ===============================

// BlocBuilder:
// يستخدم فقط لإعادة بناء الـ UI بناءً على الـ state.

// BlocConsumer:
// يحتوي على builder + listener.
// builder -> لبناء الـ UI
// listener -> للتعامل مع أحداث جانبية مثل navigation أو SnackBar


// ===============================
// 6) الفرق بين Hot Reload و Hot Restart
// ===============================

// Hot Reload:
// يعيد بناء الـ UI بسرعة.
// يحافظ على الـ state الحالية.

// Hot Restart:
// يعيد تشغيل التطبيق بالكامل.
// يمسح الـ state.


// ===============================
// 7) Expanded vs Flexible
// ===============================

// Expanded:
// يأخذ كل المساحة المتاحة المتبقية في Row أو Column.

// Flexible:
// يأخذ مساحة حسب المحتوى والمرونة المحددة.


// ===============================
// 8) Column vs ListView
// ===============================

// Column:
// يعرض عناصر ثابتة.
// لا يدعم التمرير افتراضيًا.

// ListView:
// يدعم التمرير.
// يستخدم عند وجود عناصر كثيرة أو ديناميكية.


// ===============================
// 9) final vs const
// ===============================

// final:
// يتم تعيين قيمته مرة واحدة وقت التشغيل.

// const:
// قيمة ثابتة وقت الترجمة (compile time).
// أكثر كفاءة عند الإمكان.


// ===============================
// 10) Future و async / await
// ===============================

// Future:
// يمثل قيمة ستكون متاحة في المستقبل مثل استدعاء API.

// async:
// تجعل الدالة غير متزامنة.

// await:
// تجعل التنفيذ ينتظر حتى انتهاء Future.


// ===============================
// 11) متى يحدث rebuild في Flutter؟
// ===============================

// - عند استدعاء setState()
// - عند تغير state في Bloc إذا كان الـ widget يستمع
// - عند إعادة بناء parent widget


// ===============================
// 12) كيف تتجنب rebuild غير ضروري؟
/* =============================== */

// - قسم widgets إلى أجزاء صغيرة
// - استخدم const عندما يكون ممكن
// - استخدم read بدل watch عندما لا تحتاج لإعادة البناء


// ===============================
// 13) الفرق بين List و Map في Dart
// ===============================

// List:
// مجموعة مرتبة من العناصر.
// الوصول للعناصر عن طريق index.

// Map:
// تخزن البيانات على شكل key و value.
// الوصول للعناصر عن طريق key.