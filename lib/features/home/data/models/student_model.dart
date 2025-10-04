import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

enum Status { PRESENT, ABSENT, EXCUSED }

class ChipModel {
  final String label;
  final Enum value;

  ChipModel({required this.label, required this.value});
}
