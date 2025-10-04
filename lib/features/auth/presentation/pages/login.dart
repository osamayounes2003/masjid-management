import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:masjid/core/constants/app_colors.dart';
import 'package:masjid/core/constants/app_images.dart';
import 'package:masjid/core/extensions/extensions.dart';
import 'package:masjid/core/widgets/custom_button.dart';
import 'package:masjid/core/widgets/custom_form_field.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Image.asset(
              AppImages.mishaf,
              fit: BoxFit.fill,
              width: double.infinity,
              height: Get.height * 0.35,
            ),
            Container(
              height: Get.height * 0.5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomFormField(
                    label: 'الاسم',
                  ).paddingSymmetric(horizontal: 10),
                  CustomFormField(
                    label: 'رقم الهاتف',
                  ).paddingSymmetric(horizontal: 10),
                  CustomFormField(
                    label: 'كلمة المرور',
                  ).paddingSymmetric(horizontal: 10),
                  CustomTextButton(
                    title: 'تسجيل الدخول',
                    onPressed: () {},
                    foregroundColor: AppColors.white,
                  ),
                ],
              ),
            ),
          ],
        ).scrollDirection(Axis.vertical),
      ),
    );
  }
}
