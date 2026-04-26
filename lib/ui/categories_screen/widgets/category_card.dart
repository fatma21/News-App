import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String image;
  final String text;
  final int count;
  //final VoidCallback onTap;
  CategoryCard({super.key,required this.image,required this.text,required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: count%2==0?
      Row(
        children: [
          Image.asset(image,width: 160,
            height: 160,alignment: Alignment.centerLeft,),
          Column(
            spacing: 35,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text,style: Theme.of(context).textTheme.titleSmall),
              InkWell(
                //onTap: onTap,
                child: Container(
                  padding: const EdgeInsets.only(left: 16),
                  decoration: BoxDecoration(
                    color: Color(0xff808080),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "View All",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_forward_ios, ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ):
      Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              spacing: 35,
              children: [
                Text(text,style: Theme.of(context).textTheme.titleSmall),
                InkWell(
                  //onTap: onTap,
                  child: Container(
                    padding: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      color: Color(0xff808080),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back_ios_new, ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "View All",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Image.asset(image,width: 160,
            height: 160,alignment: Alignment.centerRight,),

        ],
      ),
    );
  }
}
