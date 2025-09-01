import 'package:flutter/material.dart';
import 'package:taskati_app/core/utils/colors.dart';

showerror(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: AppColors.redColor,
      content: Text(message)));
}
