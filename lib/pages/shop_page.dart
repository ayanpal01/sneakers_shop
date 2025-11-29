import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneakers_shop/components/shoe_tile.dart';
import 'package:sneakers_shop/models/cart.dart';
import '../models/shoe.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Column(
        children: [
          // srarchbar
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200],
            ),
            padding: EdgeInsets.all(12.0),
            margin: EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text("Search"), Icon(Icons.search)],
            ),
          ),

          // message
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.0),
            child: Text(
              'Everyone Flies,....Some fly longer than others',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),

          const SizedBox(height: 20),
          // hot pictures
          Padding(
            padding: const EdgeInsets.only(top: 25.0, left: 25.0, right: 25.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Hot Picks 🔥",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "See All",
                  style: TextStyle(fontSize: 18, color: Colors.blue),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: 4, // Add a fixed number of items
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 25.0),
              itemBuilder: (context, index) {
                Shoe shoe = value.getShoeShop()[index];
                return ShoeTile(shoe: shoe);
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 55.0, left: 25.0, right: 25.0),
            child: Divider(color: Colors.grey[300]),
          ),
        ],
      ),
    );
  }
}
