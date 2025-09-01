import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/core/utils/textstyles.dart';

class TimeField extends StatelessWidget {
  const TimeField({
    super.key,
    required this.controller, required this.text, required this.onTap,
  });

  final TextEditingController controller;
  final String text;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: TextStyles.getBody(),
          ),
          Gap(6),
          TextFormField(
            onTap: onTap,
            readOnly: true,
            controller: controller,
            style: TextStyles.getBody(),
            decoration: InputDecoration(
                suffixIcon: Icon(
              Icons.watch_later_outlined,
              color: AppColors.primaryColor,
            )),
          ),
        ],
      ),
    );
  }
}
