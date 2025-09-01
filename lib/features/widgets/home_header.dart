import 'dart:io';
import 'package:flutter/material.dart';
import 'package:taskati_app/core/extensions/navigation.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/core/utils/textstyles.dart';
import 'package:taskati_app/features/profile/profile.dart';
import 'package:taskati_app/logic/services/local_helper.dart';

class HomeHeader extends StatefulWidget {
  const HomeHeader({
    super.key,
  });

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, ${(LocalHelper.getData(LocalHelper.kname) as String).split(' ').first}',
                style: TextStyles.getBody(
                    color: AppColors.primaryColor, fontSize: 18),
              ),
              Text(
                'Have a nice day',
                style: TextStyles.getBody(fontSize: 15),
              ),
            ],
          ),
        ),
        Column(
          children: [
            GestureDetector(
              onTap: () {
               PushTo(context, Profile()).then((value) => setState(() {
               }));
              },
              child: CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.primaryColor,
                child: CircleAvatar(
                  radius: 22,
                  backgroundImage: LocalHelper.getData(LocalHelper.kimage) != null
                      ? FileImage(File(LocalHelper.getData(LocalHelper.kimage)))
                      : AssetImage('assets/images/profile.png'),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
