import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_string.dart';
import 'package:news_app/home/model/model.dart';

class CustomListTile extends StatelessWidget {
  final List<Article> articles;
const  CustomListTile({super.key, required this.articles});
  
  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return Column(
          children: [
            ListTile(
              leading: Image.network(
                articles[index].urlToImage ??
                    "https://i.pinimg.com/736x/c2/a1/dd/c2a1dde6e8f5b6ef591e9193f8217bac.jpg",
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),

              title: Text(articles[index].title ?? "", style: AppString.head_3),
              subtitle: Text(
                articles[index].description ?? "",
                style: AppString.sub,
              ),
            ),
            const SizedBox(height: 10),
          ],
        );
      }, childCount: articles.length),
    );
  }
}
