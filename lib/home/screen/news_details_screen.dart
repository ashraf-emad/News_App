import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_color.dart';
import 'package:news_app/home/model/model.dart';
import 'package:news_app/home/views/news_details_body.dart';

class NewsDetailsScreen extends StatelessWidget {
    final Article article;
  const NewsDetailsScreen({super.key,required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: NewsDetailsBody(article: article),
    );
  }
}