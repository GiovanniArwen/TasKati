import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:taskati_app/core/extensions/navigation.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/core/utils/textstyles.dart';
import 'package:taskati_app/features/home/home_sceen.dart';
import 'package:taskati_app/features/pages/upload_screen.dart';
import 'package:taskati_app/logic/services/local_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      var isupload = LocalHelper.getData(LocalHelper.isupload) ?? false;
      pushWithRelacement(context, isupload ? HomeSceen() : uploadScreen());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Lottie.asset('assets/images/Task Done.json', width: 250),
            Text(
              'Taskati',
              style: TextStyles.getTitle(
                  fontSize: 30,
                  fontWeight: FontWeight.w400,
                  color: AppColors.darkColor),
            ),
            Gap(10),
            Text('It\'s Time To Get Organized!',
                style: TextStyles.getBody(
                    color: AppColors.greyColor,
                    fontSize: 17,
                    fontWeight: FontWeight.w400)),
          ],
        ),
      ),
    );
  }
}
