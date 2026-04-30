import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:news/core/theme/app_colors.dart';
import 'package:news/ui/categories_screen/widgets/category_card.dart';
import 'package:provider/provider.dart';

import '../../core/AppRoutes.dart';
import '../../core/constants/app_assets.dart';
import '../../data/data_source/news_remote_data_source.dart';
import '../../data/providers/settings_provider.dart';
import '../home_screens/home_screen.dart';
import '../home_screens/provider/home_screen_provider.dart';
import '../home_screens/search_screen/provider/search_cubit.dart';
import '../home_screens/search_screen/search_screen.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});
  List<String> text = ["General", "Business", "Sports", "Technology", "Entertainment"];
  List<String> images = [AppAssets.general, AppAssets.business, AppAssets.sports, AppAssets.technology, AppAssets.entertainment];
  List<String> themeMode=["Dark","Light"];
  @override
  Widget build(BuildContext context) {
    var settingsProvider = context.read<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BlocProvider(
                    create: (context) => SearchCubit(
                      NewsRemoteDataSource(client: http.Client()),
                    ),
                    child: const SearchScreen(),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: AppColors.darkPrimary,
        child: Column(
          children: [
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.white,
              alignment: Alignment.center,
              child: const Text("News App", style: TextStyle(color: AppColors.darkPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.home_outlined,color: Colors.white,),
                    title: const Text("Go To Home",
                      style: TextStyle(color: Colors.white,fontSize: 20,fontFamily: "Inter",fontWeight: .w700),),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.categoriesScreen,),
                  ),
                  Divider(color: Colors.white,),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.format_paint_outlined,color: Colors.white,),
                    title: const Text("Theme",
                        style: TextStyle(color: Colors.white,fontSize: 20,fontFamily: "Inter",fontWeight: .w700)),
                  ),
                  Consumer<SettingsProvider>(
                    builder: (context, settings, child) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: DropdownButton<String>(
                          value: settings.themeName,
                          isExpanded: true,
                          underline: const SizedBox(),
                          dropdownColor: Colors.white,
                          style: const TextStyle(color: Colors.white,fontSize: 20,fontFamily: "Inter",fontWeight: .w500),
                          items: themeMode.map((val) {
                            return DropdownMenuItem<String>(
                              value: val,
                              child: Text(val),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              settings.changeTheme(val == "Dark" ? ThemeMode.dark : ThemeMode.light);
                            }
                          },
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 25,),
                  Divider(color: Colors.white,),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.language,color: Colors.white,),
                    title: const Text("Language",
                        style: TextStyle(color: Colors.white,fontSize: 20,fontFamily: "Inter",fontWeight: .w700)),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.separated(
            itemBuilder: (context,index)=>InkWell(
              onTap: () {
                String categoryName = text[index];

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChangeNotifierProvider(
                      create: (context) => NewsProvider(
                        apiService: NewsRemoteDataSource(client: http.Client()),
                      )..loadSources(categoryName),
                      child: const HomeScreen(),
                    ),
                    settings: RouteSettings(arguments: categoryName),
                  ),
                );
              },
              // onTap:(){
              //   String categoryName = text[index];
              //   Provider.of<NewsProvider>(context, listen: false).loadSources(categoryName);
              //   Navigator.pushNamed(
              //     context,
              //     AppRoutes.homeScreen,
              //     arguments: text[index]);},
              child: CategoryCard(image: images[index], text: text[index],count: index,),
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemCount: images.length)
        ),
    );
  }
}

