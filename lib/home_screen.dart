import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'home_tab_part2.dart';
import 'home_tab_part3.dart';
import 'home_tab_part4.dart';
import 'home_tab_part5.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          centerTitle: true,
          leading: const Icon(Icons.menu, color: Colors.black),
          title: Image.asset('assets/logo.png', height: 40),
          actions: const [Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.search, color: Colors.black))],
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.red,
            unselectedLabelColor: Colors.black54,
            indicatorColor: Colors.red,
            tabs: [
              Tab(text: "Fashion & Lifestyle"),
              Tab(text: "Beauty & Wellness"),
              Tab(text: "Food & Beverage"),
              Tab(text: "Business"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            SingleChildScrollView(
              child: Column(
                children: const [
                  HomeTab(),
                  HomeTabPart2(),
                  HomeTabPart3(),
                  HomeTabPart4(),
                  HomeTabPart5(),
                ],
              ),
            ),
            const Center(child: Text("Beauty")),
            const Center(child: Text("Food")),
            const Center(child: Text("Business")),
          ],
        ),
      ),
    );
  }
}