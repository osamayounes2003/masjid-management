import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masjid/core/widgets/custom_appbar.dart';
import 'package:masjid/core/widgets/custom_form_field.dart';
import 'package:masjid/core/widgets/custom_search_text_field.dart';
import 'package:masjid/features/home/presentation/widgets/student_card.dart';
import 'package:masjid/features/home/presentation/widgets/student_details.dart';

import '../controllers/students_controller.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(StudentsController());
    return Scaffold(
      appBar: CustomAppbar(label: 'الصفحة الرئيسة', height: 150),
      body: Container(
        child: ListView.builder(
          itemBuilder:
              (context, index) =>
                  index == 0
                      ? CustomSearchTextField(
                        controller: controller.searchQuery,
                        onFieldSubmitted: (query) {},
                      ).paddingOnly(top: 40, left: 10, right: 10)
                      : StudentCard(
                        fullName: 'أسامة اليونس',
                        onTap: () => Get.to(StudentDetails(fullName: 'أسووم')),
                      ).paddingAll(10),
        ),
      ),
    );
  }
}
