import 'package:flutter/material.dart';

class SearchingBar extends StatelessWidget {
  const SearchingBar({super.key});

  @override
  Widget build(BuildContext context) {
      final border = const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.elliptical(15, 15)),
    );
    return Scaffold(
    
      body: Container(
            margin: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                border: border,
                focusedBorder: border,
                enabledBorder: border,
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search',
              ),
            ),
          ),
          
    );
  }
}