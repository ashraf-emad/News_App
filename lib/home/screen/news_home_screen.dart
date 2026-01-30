import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_color.dart';
import 'package:news_app/home/views/news_home_body.dart';

class NewsAppScreen extends StatelessWidget {
  const NewsAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: AppColor.background,
      body:const NewsAppBody(),
    );
  }
}