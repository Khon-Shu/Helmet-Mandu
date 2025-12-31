import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/about_us.dart';
import 'package:helemet_mandu/home_page_product/login_page.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop.dart';
import  'tab_bar_items/seach_bar.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: PreferredSize(
  preferredSize: Size.fromHeight(120),
  child: Padding(
    padding: const EdgeInsets.only(right: 10, top: 10,bottom: 10),
    child: AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      elevation: 2,
      title: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
            child: Image.asset(
              'assets/image/logo/logo.png',
              width: 60,  // Bigger size
              height: 80, // Bigger size
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(width: 12),
          Text(
            'Helmet\'s \nNepal',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ],
      ),
      actions: [
        StreamBuilder(
          stream : FirebaseFirestore.instance.collection('users')
          .where('uid',isEqualTo: FirebaseAuth.instance.currentUser?.uid)
          .snapshots(),
            builder:(context, snapshot){
              if(!snapshot.hasData){
               return Text('error Loading data');  
   }
        final  userData = snapshot.data!.docs.first;
        final name = userData['firstname'];
     
       return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
            child: Row(
              children: [
                Text('Hey! ${name}'),
                const SizedBox(width: 20),
                Icon(Icons.person, color: Colors.black),
              ],
            ),
          );
            }
        )
      ],
      bottom: const TabBar(
        labelColor: Colors.red,
        unselectedLabelColor: Colors.black,
        indicatorColor: Colors.red,
        tabs: [
          Tab(icon: Icon(Icons.shop)),
          Tab(icon: Icon(Icons.search),),
          Tab(icon: Icon(Icons.people_sharp)),
        ],
      ),
    ),
  ),
),

        body: TabBarView(
          children: [
            // SHOP TAB
            ShopPage(),

            // SEARCH TAB
            SearchingBar(),

            // ABOUT US TAB
            AboutUs(),
          ],
        ),
      ),
    );
  }

}
