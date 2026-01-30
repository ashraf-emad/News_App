import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_string.dart';

import 'package:news_app/home/model/model.dart';


class NewsDetailsBody extends StatelessWidget {
  const NewsDetailsBody({super.key, required this.article});
  final Article article;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text("News Details", style: AppString.head_1),
            Container(
              width: MediaQuery.of(context).size.width * 0.8,
        height: 200,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(
                    article.urlToImage ??
                        "https://i.pinimg.com/736x/c2/a1/dd/c2a1dde6e8f5b6ef591e9193f8217bac.jpg",
                  ),
                ),
              ),
            ),
            Text(article.title??" ",style:AppString.head_3,),
           const SizedBox(height: 15,),
            Text(article.description??"",style:AppString.sub,),
          ],
        ),
      ),
    );
  }
}
