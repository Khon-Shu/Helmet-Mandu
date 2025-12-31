
import 'package:flutter/material.dart';
import 'package:helemet_mandu/cart_page.dart';
import 'package:helemet_mandu/home_page_product/login_page.dart';
import 'package:helemet_mandu/home_page_product/products_page.dart';

class Home_Page extends StatefulWidget {
  const Home_Page({super.key});

  @override
  State<Home_Page> createState() => _Home_PageState();
}

class _Home_PageState extends State<Home_Page> {
  int currentPage = 0;
  List<Widget>  pages =[ ProductsPage() ,  CartPage()];


  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      body:  IndexedStack(
        index: currentPage,
        children: pages,
      ),
     bottomNavigationBar: ClipRRect(
  borderRadius: const BorderRadius.only(
    topLeft: Radius.circular(20),
    topRight: Radius.circular(20),
  ),
  child: BottomNavigationBar(
    backgroundColor: const Color.fromARGB(255, 215, 20, 20),
    onTap: (value){
      setState(() {
        currentPage = value;
      }
      );
    }, // Example color
    iconSize: 30,
    currentIndex: currentPage,
    selectedItemColor: Colors.white,
    unselectedItemColor: Colors.white70,
    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: '',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.shopping_cart),
        label: '',
      ),
      
    ],
  ),
),

      
    );
  }
}
