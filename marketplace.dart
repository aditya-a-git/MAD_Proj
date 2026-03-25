import 'package:flutter/material.dart';
import 'package:new_proj/market_item_card.dart';

class MarketPlace extends StatelessWidget {
  const MarketPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyMarket();
  }
}

class MyMarket extends StatefulWidget {
  const MyMarket({super.key});

  @override
  State<MyMarket> createState() => _MyMarketState();
}

class _MyMarketState extends State<MyMarket> {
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
          return MarketItemCard();
        },
      ),
    );
  }
}
