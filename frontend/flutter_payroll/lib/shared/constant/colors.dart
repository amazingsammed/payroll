import 'dart:math';

import 'package:flutter/material.dart';


class MyAppColors{
  //static Color primary = const Color(0xFF1661BE);
  static Color primary = const Color(0xFF122239);
  static Color primary2 = const Color(0xFF112C4C);
  static Color secondary = const Color(0xff224462);
  static Color buttonfills = const Color(0xff224462);
  static Color accent = const Color(0x000fffff);
  static Color boader = Colors.black12;
}

List<Color>myColors=[
  Colors.blue,
  Colors.purple,
  Colors.green,
  Colors.deepPurple,
  Colors.orange,
  Colors.deepOrange,
  Colors.blue,
  Colors.purple,
  Colors.green,
  Colors.deepPurple,
  Colors.orange,
  Colors.deepOrange
];

const SizedBox kSizedbox5  = SizedBox(width: 5,  height: 5);
const SizedBox kSizedbox10 = SizedBox(width: 10, height: 10);
const SizedBox kSizedbox20 = SizedBox(width: 20, height: 20);
const SizedBox kSizedbox30 = SizedBox(width: 30, height: 30);
const SizedBox kSizedbox40 = SizedBox(width: 40, height: 40);


const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();

String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
    length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

String generateReference() {
  int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

  // 2. convert timestamp to base36
  String base36Time = timestamp.toRadixString(36);

  // 3. generate 3 random base36 characters
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random rnd = Random();

  String randomPart = List.generate(3, (_) => chars[rnd.nextInt(chars.length)]).join();

  // 4. combine
  return base36Time.toUpperCase() + randomPart.toUpperCase();
}



String generateVoucherId() {
  // 1. current timestamp (in seconds)
  int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

  // 2. convert timestamp to base36
  String base36Time = timestamp.toRadixString(36);

  // 3. generate 3 random base36 characters
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random rnd = Random();

  String randomPart = List.generate(5, (_) => chars[rnd.nextInt(chars.length)]).join();

  // 4. combine
  return base36Time + randomPart;
}

String generateUUId() {
  // 1. current timestamp (in seconds)
  int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

  // 2. convert timestamp to base36
  String base36Time = timestamp.toRadixString(36);

  // 3. generate 3 random base36 characters
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random rnd = Random();

  String randomPart = List.generate(3, (_) => chars[rnd.nextInt(chars.length)]).join();

  // 4. combine
  return base36Time + randomPart;
}