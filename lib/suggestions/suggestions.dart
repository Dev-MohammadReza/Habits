import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:habits/suggestions/suggestion.details.dart';

import '../models/suggestion.model.dart';


final List<Suggestion> suggestions = [
  Suggestion(
    title: "title.suggestion.1".tr(),
    description: "description.suggestion.1".tr(),
    benefits: "benefits.suggestion.1".tr(),
  ),
  Suggestion(
    title: "title.suggestion.2".tr(),
    description: "description.suggestion.2".tr(),
    benefits: "benefits.suggestion.2".tr(),
  ),
  Suggestion(
    title: "title.suggestion.3".tr(),
    description: "description.suggestion.3".tr(),
    benefits: "benefits.suggestion.3".tr(),
  ),
  Suggestion(
    title: "title.suggestion.4".tr(),
    description: "description.suggestion.4".tr(),
    benefits: "benefits.suggestion.4".tr(),
  ),
  Suggestion(
    title: "title.suggestion.5".tr(),
    description: "description.suggestion.5".tr(),
    benefits: "benefits.suggestion.5".tr(),
  ),
  Suggestion(
    title: "title.suggestion.6".tr(),
    description: "description.suggestion.6".tr(),
    benefits: "benefits.suggestion.6".tr(),
  ),
  Suggestion(
    title: "title.suggestion.7".tr(),
    description: "description.suggestion.7".tr(),
    benefits: "benefits.suggestion.7".tr(),
  ),
  Suggestion(
    title: "title.suggestion.8".tr(),
    description: "description.suggestion.8".tr(),
    benefits: "benefits.suggestion.8".tr(),
  ),
  Suggestion(
    title: "title.suggestion.9".tr(),
    description: "description.suggestion.9".tr(),
    benefits: "benefits.suggestion.9".tr(),
  ),
  Suggestion(
    title: "title.suggestion.10".tr(),
    description: "description.suggestion.10".tr(),
    benefits: "benefits.suggestion.10".tr(),
  ),
];

class SuggestionsPage extends StatelessWidget {
  const SuggestionsPage({super.key});

  @override
  Widget build(BuildContext context) {

     return Scaffold(
        appBar: AppBar(
          title:  Text(
              "title.appbar.suggestions".tr(),
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700,color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          elevation: 2,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: suggestions.length,
              separatorBuilder: (context, index) => const Divider(
                height: 1,
                thickness: 0.6,
                color: Colors.grey,
                indent: 12,
                endIndent: 12,
              ),
              itemBuilder: (context, index) {
                final suggestion = suggestions[index];
                return InkWell(
                  onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => SuggestionDetailsPage(suggestion: suggestion)));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 12.0),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: Colors.deepPurple.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.emoji_events,
                            color: Colors.deepPurple,
                            size: 28,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                suggestion.title,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                suggestion.benefits,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        const Icon(
                          Icons.chevron_left,
                          color: Colors.deepPurple,
                          size: 28,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
    );
  }
}
