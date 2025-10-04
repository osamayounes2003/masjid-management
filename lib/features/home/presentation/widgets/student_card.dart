import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:masjid/core/constants/app_colors.dart';
import 'package:masjid/core/extensions/extensions.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({super.key, this.fullName, this.onTap});
  final String? fullName;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: AppColors.cyan,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Spacer(flex: 1),
          Icon(Icons.person, color: AppColors.white),
          Spacer(flex: 1),
          Text(
            fullName ?? '',
            style: TextStyle(color: AppColors.white, fontSize: 20),
          ),
          Spacer(flex: 4),
        ],
      ),
    ).onTap(onTap ?? () {});
  }
}
