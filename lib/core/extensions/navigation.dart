import 'package:flutter/material.dart';

Future PushTo(BuildContext context, Widget page) {
  return Navigator.push(context,
   MaterialPageRoute(builder: (context) => page));
}

 pushWithRelacement(BuildContext context, Widget page) {
  return Navigator.pushReplacement(context,
   MaterialPageRoute(builder: (context) => page));
}

 PushAndRemoveUntil(BuildContext context, Widget page) {
  return Navigator.pushAndRemoveUntil(
    context,
   MaterialPageRoute(builder: (context) => page),
   (route)=>false,);
}

 Pop(BuildContext context) {
  Navigator.pop(context);
}
