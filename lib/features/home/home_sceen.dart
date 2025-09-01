import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskati_app/features/widgets/Today_header%20copy.dart';
import 'package:taskati_app/features/widgets/home_header.dart';
import 'package:taskati_app/features/widgets/tasks_builder.dart';

class HomeSceen extends StatefulWidget {
  const HomeSceen({super.key});

  @override
  State<HomeSceen> createState() => _HomeSceenState();
}

class _HomeSceenState extends State<HomeSceen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
            padding: const EdgeInsets.all(22.0),
            child: Column(
              children: [
                HomeHeader(),
                Gap(25),
                TodayHeader(),
                Gap(20),
                TasksBuilder(),
              ],
            )),
      ),
    );
  }
}
