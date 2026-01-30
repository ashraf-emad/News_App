

import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_color.dart';
import 'package:news_app/core/utils/app_string.dart';
import 'package:news_app/home/model/dio.dart';
import 'package:news_app/home/model/model.dart';
import 'package:news_app/home/widgets/list_tile.dart';
import 'package:news_app/home/widgets/news_cover.dart';

class NewsAppBody extends StatefulWidget {
  const NewsAppBody({super.key});

  @override
  State<NewsAppBody> createState() => _NewsAppBodyState();
}

@override
class _NewsAppBodyState extends State<NewsAppBody> {
  List<Article> articles = [];
  int selected = 0;
    final Dioclient client = Dioclient();

  @override
  void initState() {
         super.initState();
    client.getNews('all').then((value) {
      setState(() {
        articles = value;
      });
 
    });
  }


  final List<String> articleCatogry = [
  "All",
  "publishedAt",
  "popularity",
  "relevancy",
  "entertainment",
];

  @override
  Widget build(BuildContext context) {
    return articles.isEmpty
        ? Center(child: CircularProgressIndicator(color: AppColor.primary,))
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: AppColor.background,
                  title: Text("News App", style: AppString.head_1),
                  centerTitle: true,
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text("Breaking News", style: AppString.head_2),
                  ),
                ),

NewsCover(articles: articles),

               const SliverToBoxAdapter(child: SizedBox(height: 20)),
 SliverToBoxAdapter(
                  child: SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: articleCatogry.length,
                      separatorBuilder: (context, index) =>const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            setState(() {
                              articles.clear();
                              selected = index;
                              client.getNews(articleCatogry[index]).then((
                                value,
                              ) {
                                setState(() {
                                  articles = value;
                                });
                              });
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: selected == index 
                                  ? AppColor.primary
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color:selected == index
                                    ? Colors.white
                                    : AppColor.primary,
                              ),
                            ),
                            child: Text(
                              articleCatogry[index],
                              style: TextStyle(
                                color: selected == index
                                    ? Colors.white
                                    : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
          
              const  SliverToBoxAdapter(child: SizedBox(height: 10)),
                SliverToBoxAdapter(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("News For You", style: AppString.head_2)],
                  ),
                ),
               const SliverToBoxAdapter(child: SizedBox(height: 10)),
               CustomListTile(articles: articles)
              ],
            ),
          );
  }
}
