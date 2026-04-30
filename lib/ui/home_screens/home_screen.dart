import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:news/ui/home_screens/provider/home_screen_provider.dart';
import 'package:news/ui/home_screens/search_screen/provider/search_cubit.dart';
import 'package:news/ui/home_screens/search_screen/search_screen.dart';
import 'package:news/ui/home_screens/widgets/tab_viewer_widget.dart';
import 'package:provider/provider.dart';

import '../../core/AppRoutes.dart';
import '../../core/theme/app_colors.dart';
import '../../data/data_source/news_remote_data_source.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final category = ModalRoute.of(context)!.settings.arguments as String? ?? "general";

    return Scaffold(
      appBar: AppBar(
        title: Text(category[0].toUpperCase() + category.substring(1)),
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
            ListTile(
              leading: const Icon(Icons.home_outlined,color: Colors.white,),
              title: const Text("Go To Home",
                  style: TextStyle(color: Colors.white,fontSize: 20,fontFamily: "Inter",fontWeight: .w700),),
              onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.categoriesScreen,),
            ),
            Divider(color: Colors.white,),
            ListTile(
              leading: const Icon(Icons.format_paint_outlined,color: Colors.white,),
              title: const Text("Theme",
                  style: TextStyle(color: Colors.white,fontSize: 20,fontFamily: "Inter",fontWeight: .w700)),
            ),
            ListTile(
              leading: const Icon(Icons.language,color: Colors.white,),
              title: const Text("Language",
                  style: TextStyle(color: Colors.white,fontSize: 20,fontFamily: "Inter",fontWeight: .w700)),
            ),
          ],
        ),
      ),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Something went wrong",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(provider.errorMessage!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadSources(category),
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          if (provider.sources.isEmpty) {
            return const Center(child: Text("No sources available"));
          }

          final sources = provider.sources;
          return DefaultTabController(
            key: ValueKey(category),
            length: sources.length,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                    indicatorColor: Theme.of(context).primaryColor,
                    dividerColor: Colors.transparent,
                    unselectedLabelStyle: Theme.of(context).textTheme.titleMedium,
                    labelStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).primaryColor,
                    ),
                    tabs: sources.map((s) => Tab(text: s.name)).toList(),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: TabBarView(
                      children: sources.map((s) => NewsTabContent(sourceId: s.id)).toList(),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

