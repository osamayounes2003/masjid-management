import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../data/models/student_model.dart';

class StudentsController extends GetxController {
  final searchQuery = TextEditingController();

  RxList<ChipModel> studentStatus =
      <ChipModel>[
        ChipModel(label: 'حضور', value: Status.PRESENT),
        ChipModel(label: 'غياب', value: Status.ABSENT),
        ChipModel(label: 'مبرّر', value: Status.EXCUSED),
      ].obs;

  Rx<ChipModel?> selectedStatus = Rx<ChipModel?>(null);

  void selectChip(ChipModel chip) {
    selectedStatus.value = chip;

    // Call your API here
    callApi(chip);
  }

  void callApi(ChipModel chip) {
    // Replace with your actual API request
    print('API called for ${chip.label}');
  }
}
