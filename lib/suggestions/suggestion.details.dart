import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../models/suggestion.model.dart';

class SuggestionDetailsPage extends StatelessWidget {
  final Suggestion suggestion;

  const SuggestionDetailsPage({super.key, required this.suggestion});

  String getRandomMotivation() {
    final List<String> quotes = [
      "title.angiseshi.10".tr(),
      "title.angiseshi.9".tr(),
      "title.angiseshi.8".tr(),
      "title.angiseshi.7".tr(),
      "title.angiseshi.6".tr(),
      "title.angiseshi.5".tr(),
      "title.angiseshi.4".tr(),
      "title.angiseshi.3".tr(),
      "title.angiseshi.2".tr(),
      "title.angiseshi.1".tr(),
    ];

    final random = Random();
    return quotes[random.nextInt(quotes.length)];
  }

  @override
  Widget build(BuildContext context) {
    final String randomQuote = getRandomMotivation();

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
        title:  Text(
          "title.1.suggestion.details".tr(),
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        elevation: 2,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  suggestion.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              const SizedBox(height: 16),


              Row(
                children: [
                  Text(
                    "Text.description".tr(),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),SizedBox(width: 5,),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(':',style: TextStyle(fontSize: 25),),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  suggestion.description,
                  style: const TextStyle(fontSize: 16, height: 1.6,color: Colors.purple),
                ),
              ),
              const SizedBox(height: 24),

              Center(
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Text(
                    randomQuote,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.orange,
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