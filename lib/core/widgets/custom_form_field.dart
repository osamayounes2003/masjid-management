import 'package:flutter/material.dart';
import 'package:masjid/core/constants/app_colors.dart';

class CustomFormField extends FormField<String> {
  CustomFormField({
    Key? key,
    String? initialValue,
    FormFieldValidator<String>? validator,
    FormFieldSetter<String>? onSaved,
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
    this.label,
  }) : super(
         key: key,
         initialValue: initialValue ?? '',
         validator: validator,
         onSaved: onSaved,
         autovalidateMode: autovalidateMode,
         builder: (FormFieldState<String> state) {
           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               TextField(
                 decoration: InputDecoration(
                   border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(27),
                     borderSide: BorderSide(width: 1, color: AppColors.grey),
                   ),
                   labelText: label,

                   errorText: state.errorText,
                   focusedBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(27),
                     borderSide: BorderSide(width: 1, color: AppColors.cyan),
                   ),
                 ),
                 controller: TextEditingController(text: state.value)
                   ..selection = TextSelection.fromPosition(
                     TextPosition(offset: state.value?.length ?? 0),
                   ),
                 onChanged: (val) => state.didChange(val),
               ),
             ],
           );
         },
       );

  final String? label;
}
