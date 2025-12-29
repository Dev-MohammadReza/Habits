import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AbutMyScreen extends StatelessWidget {
  final String email = 'r27488999@gmail.com';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            CupertinoIcons.arrow_right,
            size: 40,
            color: Colors.purple.shade900,
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.only(right: 70),
          child: Text(
            "title.appbar.abutmy".tr(),
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, top: 20),
              child: Row(
                children: [
                  Text(
                    "Text.description".tr(),
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                      color: Colors.purple.shade900,
                    ),
                  ),
                  SizedBox(width: 2),
                  Text(
                    ':',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 19),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                right: 20,
                left: 20,
                bottom: 10,
              ),
              child: Text(
                "title.abut.my".tr(),
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: email));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Center(
                        child: Text(
                          "title.copy.email".tr(),
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: Text(
                    email,
                    style: TextStyle(color: Colors.blue, fontSize: 20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
