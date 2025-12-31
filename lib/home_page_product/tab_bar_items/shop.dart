import 'dart:async';
import 'package:flutter/material.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop_items/navigation_page/accessories_page.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop_items/navigation_page/bag_items.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop_items/navigation_page/gloves_item.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop_items/navigation_page/tyre_page.dart';

// Import the destination pages
import 'shop_items/navigation_page/helmets_page.dart'; 


class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  

  final List<String> _images = [
    'assets/image/home_screen/1.jpg',
    'assets/image/home_screen/2.jpg',
    'assets/image/home_screen/3.webp',
    'assets/image/home_screen/5.jpg',
  ];

  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentIndex < _images.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> items = [
    {'icon': Icons.sports_motorsports, 'label': 'Helmet'},
    {'icon': Icons.front_hand, 'label': 'Gloves'},
    {'icon': Icons.backpack, 'label': 'Bags'},
    {'icon': Icons.directions_bike_sharp, 'label': 'Tyres'},
    {'icon': Icons.build, 'label': 'Accessories'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
         const Padding(
            padding: EdgeInsets.all(5.0),
            child: Divider(thickness: 2.0, color: Colors.black),
          ),
          Container(
            height: 250,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: PageView.builder(
              itemCount: _images.length,
              controller: _pageController,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    _images[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Divider(thickness: 2.0, color: Colors.black),
          ),
         
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 0,
              children: List.generate(items.length, (index) {
                final icon = items[index]['icon'] as IconData;
                final label = items[index]['label'] as String;
                return GestureDetector(
                  onTap: () => _navigateToPage(label),
                  child: buildGridItem(icon, label, index),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToPage(String label) {
    Widget page;
    switch (label) {
      case 'Helmet':
        page = const HelmetsPage();
        break;
      case 'Gloves':
        page = const GlovesPage();
        break;
      case 'Bags':
        page = const BagsPage();
        break;
      case 'Tyres':
       page = const TyrePage();
        break;
      case 'Accessories':
        page = const AccessoriesPage();
        break;
      default:
        return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Widget buildGridItem(IconData icon, String label, int index) {
    bool isLeftColumn = index % 2 == 0;

    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border(
          bottom: const BorderSide(color: Colors.black, width: 2),
          right: isLeftColumn
              ? const BorderSide(color: Colors.black, width: 2)
              : BorderSide.none,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 50, color: Colors.black),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
