import 'package:flutter/cupertino.dart';

// ignore: must_be_immutable
class CustomAlert extends StatelessWidget {
  String title;
  String content;
  CustomAlert({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        CupertinoDialogAction(
          child: const Text('OK'),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
