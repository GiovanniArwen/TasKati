import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/core/utils/textstyles.dart';
import 'package:taskati_app/features/widgets/task_card.dart';
import 'package:taskati_app/logic/models/task_model.dart';
import 'package:taskati_app/logic/services/local_helper.dart';

class TasksBuilder extends StatefulWidget {
  const TasksBuilder({
    super.key,
  });

  @override
  State<TasksBuilder> createState() => _TasksBuilderState();
}

String selectedDate = DateFormat("yyyy-MM-dd").format(DateTime.now());

class _TasksBuilderState extends State<TasksBuilder> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          DatePicker(
            DateTime.now(),
            height: 100,
            width: 70,
            initialSelectedDate: DateTime.now(),
            selectionColor: AppColors.primaryColor,
            selectedTextColor: Colors.white,
            dayTextStyle: TextStyles.getBody(),
            monthTextStyle: TextStyles.getBody(),
            dateTextStyle: TextStyles.getBody(),
            onDateChange: (date) {
              setState(() {
                selectedDate = DateFormat("yyyy-MM-dd").format(date);
              });
            },
          ),
          Gap(17),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: LocalHelper.taskBox.listenable(),
              builder: (context, box, child) {
                List<TaskModel> tasks = [];
                for (var model in box.values) {
                  if (model.date == selectedDate) {
                    tasks.add(model);
                  }
                }
                if (tasks.isEmpty) {
                  return Center(
                    child: Column(
                      children: [
                        Lottie.asset("assets/images/NotFound.json"),
                        Text(
                          "No Tasks Found",
                          style:
                              TextStyles.getBody(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.separated(
                    itemBuilder: (context, index) {
                      return taskCard(
                        task: tasks[index],
                        onComplete: () {
                          box.put(tasks[index].id,
                              tasks[index].copyWith(isCompleted: true));
                        },
                        onDelete: () {
                          box.delete(tasks[index].id);
                        },
                      );
                    },
                    separatorBuilder: (context, index) => Gap(10),
                    itemCount: tasks.length);
              },
            ),
          ),
        ],
      ),
    );
  }
}
