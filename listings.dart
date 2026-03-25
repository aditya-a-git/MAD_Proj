import 'package:flutter/material.dart';
import 'package:new_proj/add_edit_item.dart';
import 'package:new_proj/list_item_card.dart';

class Listings extends StatelessWidget {
  const Listings({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyListings();
  }
}

class MyListings extends StatefulWidget {
  const MyListings({super.key});

  @override
  State<MyListings> createState() => _MyListingsState();
}

class _MyListingsState extends State<MyListings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          childAspectRatio: 0.7,
        ),
        itemCount: 1,
        itemBuilder: (context, index) {
          return ListItemCard();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) {
                return AddEdit();
              },
            ),
          );
        },
        tooltip: "Add Item",
        child: Icon(Icons.add),
      ),
    );
  }
}
