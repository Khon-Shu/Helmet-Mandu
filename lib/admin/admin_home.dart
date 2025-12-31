import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:helemet_mandu/admin/tab_bar_admin/add_product.dart';
import 'package:helemet_mandu/admin/tab_bar_admin/orders.dart';
import 'package:helemet_mandu/admin/tab_bar_admin/update_product.dart';
import 'package:helemet_mandu/admin/tab_bar_admin/users.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(160),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: AppBar(
              title: Text('Helmet\'s \nMandu'),
              leading:Image.asset('assets/image/logo/logo.png'),
              actions: [
                Row(
                  children: [
                    Text('Hey Admin'),
                    IconButton(onPressed: (){
                    }, icon: Icon(Icons.person))
                  ],
                )
              ],
              bottom: TabBar(
                tabs:[
                Tab(icon: Icon(Icons.production_quantity_limits_sharp)),
                Tab(icon: FaIcon(FontAwesomeIcons.eye)),  
                Tab(icon: FaIcon(FontAwesomeIcons.bagShopping)),
                Tab(icon: FaIcon(FontAwesomeIcons.users)),
                              
                ]
                 ),
            ),
          ),
        ),
        body: TabBarView(
          children:[
            AddProduct(),
            UpdateProduct(),
            Orders(),
            Users()
          ]

           ),
      ),
    );
  }
}