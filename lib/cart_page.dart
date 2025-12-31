
import 'package:provider/provider.dart';
import 'cart_providers.dart';
import 'package:flutter/material.dart';


class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProviders>(context).cart;
    double _totalprice =0;

    for (var items in cart){
      final price = items['price'] as num;
      final quantity = items['quantiy']??1;
      _totalprice += price * quantity;
     
    }
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('Cart'),

      ),
      body: 
      Column(
        children: [
          cart.isNotEmpty?
          Expanded(
            child: ListView.builder(
            itemCount: cart.length,
            itemBuilder: (context, index){
               final cartItems = cart[index];
               final firstimage =(cartItems['imageUrl'] as List)[0];
               print(cartItems['imageUrl']);
                return ListTile(
                  leading: ClipOval(
                    child: Image.asset(firstimage) ,
                    
                  ),
                  title: Text(cartItems['title'] as String,
                      style: Theme.of(context).textTheme.bodyMedium,),
                  subtitle: Text("Size: ${cartItems['size']}"),
                  trailing: ElevatedButton(
                    onPressed: (){
                      Provider.of<CartProviders>(context, listen: false).removeProduct(cartItems);
                    },
                    child: Icon(Icons.delete,
                    color: Colors.red,),
                  ),
                );
            }),
          )
          :
          Center(child: Text('You Cart Is Empty')),
          
          if(cart.isNotEmpty)
          Container(
            padding: EdgeInsets.all(16),
            child:
             Row(
               children: [
                Text('Total Price: Rs ${_totalprice}'),
                SizedBox(width: 10),
                 Expanded(
                   child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 101, 155, 26),
                      minimumSize: Size(double.infinity, 45),
                    ),
                    onPressed: (){
                               
                               },
                   child: Text('Buy Now',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                      )
                    
                    )),
                 ),
               ],
             ),
          ),
          ]
      ),
      
    );
  }
}