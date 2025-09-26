import 'package:e_commerce_app/widget/all_products_card.dart';
import 'package:e_commerce_app/widget/category_tile.dart';
import 'package:e_commerce_app/widget/support_widget.dart';
import 'package:flutter/material.dart';

import '../widget/button_all_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List categories = [
    "assets/images/headphone_icon.png",
    "assets/images/laptop.png",
    "assets/images/TV.png",
    "assets/images/watch.png",
  ];

  String getCreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good morning";
    } else if (hour >= 12 && hour < 18) {
      return "Good day";
    } else if (hour >= 18 && hour < 23) {
      return "Good evening";
    } else {
      return "Good night";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
            child: Column(
              children: [
                // ---------- Header ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Hey, Man", style: AppWidget.boldTextFieldStyle()),
                        Text(getCreeting(),
                            style: AppWidget.lightTextFieldStyle()),
                      ],
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(60.0),
                      child: Image.asset(
                        "assets/images/boy.png",
                        height: 70,
                        width: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30.0),

                // ---------- Search ----------
                Container(
                  padding: const EdgeInsets.only(left: 20.0),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20)),
                  width: MediaQuery.of(context).size.width,
                  child: TextField(
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search Product",
                        helperStyle: AppWidget.lightTextFieldStyle(),
                        prefixIcon: IconButton(
                            onPressed: () {}, icon: const Icon(Icons.search))),
                  ),
                ),

                const SizedBox(height: 30.0),

                // ---------- Categories ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Categories",
                        style: AppWidget.minBoldTextFieldStyle()),
                    Text("see all", style: AppWidget.orangeTextFieldStyle()),
                  ],
                ),

                const SizedBox(height: 10.0),

                Row(
                  children: [
                    ButtonAllWidget(),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 20.0),
                        height: 90,
                        child: ListView.builder(
                            itemCount: categories.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return CategoryTile(image: categories[index]);
                            }),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30.0),

                // ---------- Products ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("All Products",
                        style: AppWidget.minBoldTextFieldStyle()),
                    Text("see all", style: AppWidget.orangeTextFieldStyle()),
                  ],
                ),

                const SizedBox(height: 20.0),

                // ✅ Сетка товаров без списка products
                GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 карточки в строке
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.8,
                  ),
                  children: const [
                    AllProductsCard(
                      imagePath: "assets/images/headphone_icon.png",
                      textCard: "Headphone",
                      price: "\$120",
                    ),
                    AllProductsCard(
                      imagePath: "assets/images/laptop.png",
                      textCard: "Laptop",
                      price: "\$900",
                    ),
                    AllProductsCard(
                      imagePath: "assets/images/watch.png",
                      textCard: "Watch",
                      price: "\$250",
                    ),
                    AllProductsCard(
                      imagePath: "assets/images/TV.png",
                      textCard: "TV",
                      price: "\$700",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
