import 'package:flutter/material.dart';
import 'package:new_proj/listings.dart';
import 'package:new_proj/marketplace.dart';
import 'package:new_proj/requests.dart';

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "home_page",
      theme: ThemeData(
        useSystemColors: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Smart Resource Swap"),
          centerTitle: true,
          bottom: TabBar.secondary(
            indicatorColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 4,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white,
            splashFactory: InkSplash.splashFactory,
            tabs: [
              Tab(text: "Marketplace"),
              Tab(text: "Listings"),
              Tab(text: "Requests"),
            ],
          ),
        ),
        body: TabBarView(children: [MarketPlace(), Listings(), Requests()]),
      ),
    );
  }
}
