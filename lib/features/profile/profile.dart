import 'package:flutter/material.dart';
import 'package:taskati_app/logic/services/local_helper.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    var isDark = LocalHelper.getData(LocalHelper.isdark) ?? false;
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                bool isdark = LocalHelper.getData(LocalHelper.isdark) ?? false;
                LocalHelper.cachData(LocalHelper.isdark, !isdark);
                setState(() {
                  
                });
              },
              icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode)),
        ],
      ),
    );
  }
}
