import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masjid/core/constants/app_colors.dart';
import 'package:masjid/core/widgets/custom_appbar.dart';
import 'package:masjid/features/home/presentation/controllers/students_controller.dart';
import 'package:masjid/features/home/presentation/widgets/student_card.dart';
import '../../../../core/widgets/chips_card.dart';

class StudentDetails extends StatelessWidget {
  const StudentDetails({super.key, this.fullName});

  final String? fullName;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StudentsController());

    return Scaffold(
      appBar: CustomAppbar(label: 'الحضور اليومي'),
      body: Container(
        child: Column(
          children: [
            StudentCard(fullName: fullName ?? '').paddingOnly(top: 40),
            SizedBox(height: 16),
            Container(
              width: double.infinity,
              child: ChipsCard(
                title: 'الحضور',
                list: controller.studentStatus,
                selectedItem: controller.selectedStatus,
                onChipSelected: controller.selectChip,
              ),
            ),
          ],
        ),
      ).paddingSymmetric(horizontal: 10),
    );
  }
}
