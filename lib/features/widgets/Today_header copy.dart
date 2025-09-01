import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskati_app/core/extensions/main_button.dart';
import 'package:taskati_app/core/extensions/navigation.dart';
import 'package:taskati_app/core/utils/textstyles.dart';
import 'package:taskati_app/features/add_task/addEdit_task.dart';

class TodayHeader extends StatefulWidget {
  const TodayHeader({
    super.key,
  });

  @override
  State<TodayHeader> createState() => _TodayHeaderState();
}

class _TodayHeaderState extends State<TodayHeader> {
  DateTime selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormat("MMMM d,yyyy").format(selectedDate),
                    style:
                        TextStyles.getTitle( fontSize: 18),
                  ),
                  
                  Text(
                    DateFormat.EEEE().format(selectedDate),
                    style:
                        TextStyles.getTitle(fontSize: 20,),
                  ),
                ],
              ),
            ),
            MainButton(
                width: 138, fontsize: 15, text: "+ Add Task", onPressed: () {
                  PushTo(context, AddEditTask());
                })
          ],
        ),

      ],
    );
  }
}
