import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:helemet_mandu/cart_providers.dart';
import 'package:helemet_mandu/front_page.dart';
import 'package:helemet_mandu/home_page.dart';
import 'package:helemet_mandu/home_page_product/login_page.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop_items/navigation_page/helmets_page.dart';
import 'package:provider/provider.dart';
import  'firebase_options.dart';
import 'admin/admin_home.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{

  const MyApp ({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProviders(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 242, 34, 19),
          primary: const Color.fromARGB(255, 242, 34, 19),
        ),
        textTheme: TextTheme(
          bodySmall: TextStyle(
            fontSize: 14,
          
          ),
          bodyMedium: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold
          ),
          titleLarge: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),
          titleMedium: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold
          ),
          
        ),
        appBarTheme: AppBarTheme(
          iconTheme: IconThemeData(
            color: Colors.black
          )
      
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor:  Color.fromARGB(255, 219, 83, 71),
        )
        ),
      home: Home_Page()
      
      ),
    );
  }
}