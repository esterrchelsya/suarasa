import 'package:flutter/material.dart';

class UserState {
  static ValueNotifier<String?> profileImage = ValueNotifier<String?>(
    "https://i.ibb.co.com/xtfRkRxN/Timun-Mas.jpg",
  );

  // Contoh nama panjang awal
  static ValueNotifier<String> userName = ValueNotifier<String>("Jane Cooper");
}
