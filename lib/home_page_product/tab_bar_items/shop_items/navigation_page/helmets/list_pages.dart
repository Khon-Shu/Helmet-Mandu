import 'package:flutter/material.dart';

class ProductList extends StatelessWidget {
  final String title;
  final double price;
  final String image;

  const ProductList({
    super.key,
    required this.title,
    required this.price,
    required this.image,
    });

  @override
  Widget build(BuildContext context) {
    return  Container(
               margin: const EdgeInsets.all(8),
               padding: EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadiusDirectional.only(topStart: Radius.circular(20),  topEnd:Radius.circular(20) ),
               //border: Border.all(color: Colors.black),
               // color: const Color.fromARGB(255, 169, 167, 167)
                
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset( 
                      image,
                      height: 120,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      ),
                      SizedBox(height: 8),
                      Center(
                        child: Text(title,
                      style: Theme.of(context).textTheme.bodyMedium,),
                      ),
                ],
              ),
            );
  }
}