import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:masjid/core/constants/app_colors.dart';
import '../../features/home/data/models/student_model.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChipsCard extends StatelessWidget {
  final String title;
  final RxList<ChipModel> list;
  final Rx<ChipModel?> selectedItem;
  final Function(ChipModel) onChipSelected;

  const ChipsCard({
    super.key,
    required this.title,
    required this.list,
    required this.selectedItem,
    required this.onChipSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.greyCard,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => Text(
              '$title (${list.length})',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 8),
          Obx(
            () => Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  list.map((chip) {
                    bool isSelected = selectedItem.value?.label == chip.label;
                    return GestureDetector(
                      onTap: () => onChipSelected(chip),
                      child: Chip(
                        label: Text(
                          chip.label,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                        backgroundColor:
                            isSelected
                                ? Color(0xffA772EB)
                                : Color(0xffD9D9D9).withOpacity(0.25),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 4,
                        shadowColor: Colors.black,
                      ),
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomChipWrapper extends StatelessWidget {
  const CustomChipWrapper({
    super.key,
    required this.list,
    required this.selectedItem,
  });

  final List<ChipModel> list;
  final Rx<ChipModel?> selectedItem; // only one selected item

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Wrap(
        children:
            list.map((e) {
              bool isSelected = selectedItem.value?.label == e.label;

              return GestureDetector(
                onTap: () {
                  selectedItem.value = e; // select this chip
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Chip(
                    label: Text(
                      e.label,
                      style: TextStyle(
                        fontSize: 18,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                    backgroundColor:
                        isSelected
                            ? Color(0xffA772EB)
                            : Color(0xffD9D9D9).withOpacity(0.25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 4,
                    shadowColor: Colors.black,
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}
