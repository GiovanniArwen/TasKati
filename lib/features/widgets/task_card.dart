import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskati_app/core/constants/tasks_colors.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/core/utils/textstyles.dart';
import 'package:taskati_app/features/add_task/addEdit_task.dart';
import 'package:taskati_app/logic/models/task_model.dart';

import '../../core/extensions/navigation.dart';

class taskCard extends StatelessWidget {
  const taskCard({
    super.key,
    required this.task,
    required this.onComplete,
    required this.onDelete,
  });
  final TaskModel task;
  final Function() onComplete;
  final Function() onDelete;
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      onDismissed: (direction) {
        if (direction == DismissDirection.startToEnd) {
          onComplete();
        }
        else
        {
          onDelete();
        }
      },
      background: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.green,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                Icons.check,
                size: 18,
              ),
              Gap(4),
              Text(
                'Complete',
                style: TextStyles.getBody(fontSize: 13),
              )
            ],
          ),
        ),
      ),
      secondaryBackground: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.redColor,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(
                Icons.delete,
                size: 18,
              ),
              Gap(4),
              Text(
                'Delete',
                style: TextStyles.getBody(fontSize: 13),
              )
            ],
          ),
        ),
      ),
      child: GestureDetector(
         onTap: (){
          PushTo(context, AddEditTask(taskModel: task,));
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: task.isCompleted ? Colors.green : taskColors[task.color],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.getTitle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.white)),
                    if (task.description?.isNotEmpty == true) ...{
                      Text(task.description ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.getBody(
                              fontWeight: FontWeight.w300, color: Colors.white)),
                    },
                    Gap(6),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          color: Colors.white,
                          size: 17,
                        ),
                        Gap(6),
                        Text(' ${task.startTime} - ${task.endTime} ',
                            style: TextStyles.getSmall(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: Colors.white)),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(8),
              Container(
                width: 1,
                height: 50,
                color: Colors.white,
              ),
              Gap(4),
              RotatedBox(
                quarterTurns: 3,
                child: Text(task.isCompleted ? "COMPLETED" : "TODO",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.getSmall(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
