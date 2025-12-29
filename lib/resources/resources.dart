import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ResourcesScreen extends StatelessWidget {
  final String email = 'r27488999@gmail.com';
  const ResourcesScreen({super.key});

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
            size: 35,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.purple.shade700,
        title: Padding(
          padding: const EdgeInsets.only(right: 95),
          child: Text("title.elevesion".tr(),style: TextStyle(color: Colors.white,fontSize: 25),),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(right: 20,left: 20,top: 20,bottom: 10),
          child: Column(
            children: [
              Text("title.big.resources".tr(),style: TextStyle(fontSize: 20),),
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
                        duration: Duration(seconds: 2),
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
      ),
    );
  }
}
