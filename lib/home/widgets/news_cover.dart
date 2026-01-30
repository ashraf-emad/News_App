import 'package:flutter/material.dart';
import 'package:news_app/home/model/model.dart';
import 'package:news_app/home/screen/news_details_screen.dart';

class NewsCover extends StatelessWidget {
  final List<Article> articles;
   NewsCover({super.key, required this.articles});


  @override
  Widget build(BuildContext context) {
    return   SliverToBoxAdapter(
                  child: SizedBox(
                    height: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>NewsDetailsScreen(article: articles[index],)),
                            );
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.8,

                            margin:const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              image: DecorationImage(
                                image: NetworkImage(
                                  articles[index].urlToImage ??
                                      "https://i.pinimg.com/736x/c2/a1/dd/c2a1dde6e8f5b6ef591e9193f8217bac.jpg",
                                ),
                                fit: BoxFit.cover,
                                
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
  }
}