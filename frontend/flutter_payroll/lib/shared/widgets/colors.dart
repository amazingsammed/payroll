import 'dart:math';

import 'package:flutter/material.dart';


class MyAppColors{
  static Color primary = const Color(0xFF122239);
  static Color secondary = const Color(0xff224462);
  static Color buttonfills = const Color(0xff224462);
  static Color accent = const Color(0x000fffff);
  static Color boader = Colors.black12;
}


const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();

String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
    length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));