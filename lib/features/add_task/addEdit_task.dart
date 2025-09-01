import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:taskati_app/core/constants/tasks_colors.dart';
import 'package:taskati_app/core/extensions/main_button.dart';
import 'package:taskati_app/core/extensions/navigation.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/core/utils/textstyles.dart';
import 'package:taskati_app/features/widgets/time_field.dart';
import 'package:taskati_app/logic/models/task_model.dart';
import 'package:taskati_app/logic/services/local_helper.dart';

class AddEditTask extends StatefulWidget {
  const AddEditTask({super.key, this.taskModel});
  final TaskModel? taskModel;
  @override
  State<AddEditTask> createState() => _AddEditTaskState();
}

class _AddEditTaskState extends State<AddEditTask> {
  var titleController = TextEditingController();
  var descriptionController = TextEditingController();
  var dateController = TextEditingController();
  var startTimeController = TextEditingController();
  var endTimeController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  int selectedColor = 0;
  @override
  void initState() {
    super.initState();
    titleController.text = widget.taskModel?.title ?? '';
    descriptionController.text = widget.taskModel?.description ?? '';
    dateController.text = widget.taskModel?.date ??
        DateFormat("yyyy-MM-dd").format(DateTime.now());
    startTimeController.text = widget.taskModel?.startTime ??
        DateFormat("hh:mm a").format(DateTime.now());
    endTimeController.text = widget.taskModel?.endTime ??
        DateFormat("hh:mm a").format(DateTime.now());
    selectedColor = widget.taskModel?.color ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: MainButton(
            text: widget.taskModel != null ? 'Update Task' : 'Create Task',
            fontsize: 20,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                String id = '';
                if (widget.taskModel != null) {
                  id = widget.taskModel!.id;
                } else {
                  id = DateTime.now().millisecondsSinceEpoch.toString();
                }
                //  var id = UniqueKey().toString();
                LocalHelper.cachTask(
                    id,
                    TaskModel(
                        id: id,
                        title: titleController.text,
                        description: descriptionController.text,
                        date: dateController.text,
                        startTime: startTimeController.text,
                        endTime: endTimeController.text,
                        color: selectedColor,
                        isCompleted: false));
                Navigator.pop(context);
              }
            }),
      ),
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Pop(context);
            },
            icon: Icon(Icons.arrow_back_ios)),
        centerTitle: true,
        title: Text(
          'Add Task',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Title',
                style: TextStyles.getBody(fontWeight: FontWeight.w600),
              ),
              Gap(6),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter title';
                  }
                  return null;
                },
                decoration: InputDecoration(
                    hintText: "Enter title",
                    hintStyle: TextStyles.getBody(
                        color: const Color.fromARGB(255, 139, 139, 139))),
                controller: titleController,
              ),
              Gap(12),
              Text(
                'Description',
                style: TextStyles.getBody(),
              ),
              Gap(6),
              TextFormField(
                maxLines: 3,
                controller: descriptionController,
                decoration: InputDecoration(
                    hintText: "Enter description",
                    hintStyle: TextStyles.getBody(
                        color: const Color.fromARGB(255, 139, 139, 139))),
              ),
              Gap(12),
              Date(),
              Gap(12),
              TimeSelection(),
              colorSelection(),
            ],
          ),
        ),
      ),
    );
  }

  Column colorSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(12),
        Text(
          'Color',
          style: TextStyles.getBody(),
        ),
        Gap(10),
        Row(
          spacing: 5,
          children: List.generate(taskColors.length, (index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedColor = index;
                });
              },
              child: CircleAvatar(
                backgroundColor: taskColors[index],
                child: selectedColor == index
                    ? Icon(
                        Icons.check,
                        color: Colors.white,
                      )
                    : null,
              ),
            );
          }),
        ),
      ],
    );
  }

  Column Date() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date',
          style: TextStyles.getBody(),
        ),
        Gap(6),
        TextFormField(
          onTap: () async {
            var selectedDate = await showDatePicker(
              context: context,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 365 * 3)),
            );
            if (selectedDate != null) {
              dateController.text = DateFormat(
                "yyyy-MM-dd",
              ).format(selectedDate);
            }
          },
          controller: dateController,
          readOnly: true,
          style: TextStyles.getBody(),
          decoration: InputDecoration(
              suffixIcon: Icon(
            Icons.calendar_month,
            color: AppColors.primaryColor,
          )),
        ),
      ],
    );
  }

  Row TimeSelection() {
    return Row(
      children: [
        TimeField(
          controller: startTimeController,
          onTap: () async {
            var selectedTime = await showTimePicker(
                context: context, initialTime: TimeOfDay.now());
            if (selectedTime != null) {
              startTimeController.text = selectedTime.format(context);
            }
          },
          text: "Start Time",
        ),
        Gap(12),
        TimeField(
          controller: endTimeController,
          onTap: () async {
            var selectedTime = await showTimePicker(
                context: context, initialTime: TimeOfDay.now());
            if (selectedTime != null) {
              endTimeController.text = selectedTime.format(context);
            }
          },
          text: "End Time",
        )
      ],
    );
  }
}
