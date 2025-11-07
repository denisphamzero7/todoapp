import 'package:flutter/material.dart';
import 'package:provider_app/page/homepage.dart'; // Dòng này giờ đã đúng!

void main() {
  runApp(const MyApp());
}

// Đây là class Widget (cấu hình), nó chỉ cần tạo ra State
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState(); // Bổ sung dòng này
}

// Đây là class State (trạng thái), nó giữ phương thức build()
class _MyAppState extends State<MyApp> {

  // Di chuyển phương thức build() của bạn từ MyApp vào đây
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(),
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}