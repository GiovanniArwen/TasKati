import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskati_app/core/extensions/main_button.dart';
import 'package:taskati_app/core/extensions/navigation.dart';
import 'package:taskati_app/core/utils/colors.dart';
import 'package:taskati_app/features/home/home_sceen.dart';
import 'package:taskati_app/core/functions/dialoug.dart';
import 'package:taskati_app/logic/services/local_helper.dart';

class uploadScreen extends StatefulWidget {
  const uploadScreen({super.key});

  @override
  State<uploadScreen> createState() => _uploadScreenState();
}

class _uploadScreenState extends State<uploadScreen> {
  String? path;
  var nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        actions: [
          TextButton(
              onPressed: () {
                if (path != null && nameController.text.isNotEmpty) {
                  LocalHelper.cachData(LocalHelper.kname, nameController.text);
                  LocalHelper.cachData(LocalHelper.kimage, path);
                  LocalHelper.cachData(LocalHelper.isupload, true);
                  pushWithRelacement(context, HomeSceen());
                } else if (path == null && nameController.text.isEmpty) {
                  showerror(context, 'please enter your name & uplaod Image');
                } else if (path == null && nameController.text.isNotEmpty) {
                  showerror(context, 'please select an image');
                } else if (path != null && nameController.text.isEmpty) {
                  showerror(context, 'please enter your name');
                }
              },
              child: const Text('Done'))
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  showbottomsheet(context);
                },
                child: Stack(
                  children: [
                    path != null
                        ? ClipOval(
                            child: Image.file(
                            File(path ?? ''),
                            width: 140,
                            height: 140,
                          ))
                        : const CircleAvatar(
                            radius: 70,
                            backgroundColor: AppColors.primaryColor,
                            backgroundImage:
                                AssetImage('assets/images/profile.png'),
                          ),
                    Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 17,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.camera_alt,
                            color: AppColors.primaryColor,
                          ),
                        ))
                  ],
                ),
              ),
              Gap(20),
              Divider(),
              Gap(20),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(hintText: 'Enter your name'),
              )
            ],
          ),
        ),
      ),
    );
  }

  showbottomsheet(BuildContext context) async {
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return Container(
            padding: EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              MainButton(
                fontsize: 26,
                text: 'Upload From Camera',
                onPressed: () {
                  uplaodImage(true);
                },
              ),
              Gap(10),
              MainButton(
                fontsize: 26,
                text: 'Upload From Gallery',
                onPressed: () {
                  uplaodImage(false);
                },
              ),
            ]),
          );
        });
  }

  uplaodImage(bool isCamera) async {
    await ImagePicker()
        .pickImage(source: isCamera ? ImageSource.camera : ImageSource.gallery)
        .then((picker) {
      if (picker != null) {
        setState(() {
          path = picker.path;
        });
      }
    });
  }
}
