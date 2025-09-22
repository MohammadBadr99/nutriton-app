import 'dart:ui';
import 'package:flutter/material.dart';

String? validators(var value) {
  if (value!.isEmpty) {
    return "This field can't be empty";
  }
  return null;
}

Color changeColorStatus(bool status) {
  if (status == true) {
    return Colors.deepOrange;
  } else {
    return Colors.grey;
  }
}
