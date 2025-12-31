import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:helemet_mandu/cart_providers.dart';
import 'dart:async';
import 'package:helemet_mandu/global_variables.dart';
import 'package:provider/provider.dart';

class ProductDetails extends StatefulWidget {
  final Map<String, Object> product;

  const ProductDetails({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  bool _isExpanded = false;
  late int _currentSize = 0;
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late List<String> _imageStorer;
  
  Timer? _timer;

  @override
  void initState() {
    super.initState();
  
    // Initialize image list
    _imageStorer = List<String>.from(widget.product['imageUrl'] as List);

    // Start auto-scroll timer
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_imageStorer.isEmpty || !_pageController.hasClients) return;

      if (_currentPage < _imageStorer.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }
  void onTap(){
    if (_currentSize != 0){
        Provider.of<CartProviders>(context, listen: false).addproduct({
      'id': widget.product['id'],
      'title': widget.product['title'],
      'price':widget.product['price'],
      'brand': widget.product['brand'],
      'size': _currentSize,
      'imageUrl': widget.product['imageUrl'],
    
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Product Added to Cart Sucessfully')));
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please select size')));
    }

    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Product Details',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Text(
            widget.product['title'] as String,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Spacer(),
          SizedBox(
            height: 250,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _imageStorer.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Image.asset(
                    _imageStorer[index],
                    fit: BoxFit.contain,
                  ),
                );
              },
            ),
          ),
          Spacer(),
          Container(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 219, 83, 71),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(40))
            ),
           // margin: const EdgeInsets.all(16),
           padding: EdgeInsets.all(20),
            child: Column(
              children: [
              SizedBox(height: 20),
                   Text("Rs. ${widget.product['price'] as double}",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold
                    ),
                    ),
                
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (widget.product['size'] as List<int>).length,
                    itemBuilder: (context, index){
                      final size =(widget.product['size'] as List<int>)[index];
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: GestureDetector(
                          onTap: (){
                            setState(() {
                              _currentSize = size;
                            });
                          },
                          child: Chip(
                            backgroundColor: size == _currentSize?
                             Color.fromRGBO(223, 144, 26, 1): const Color.fromARGB(255, 246, 246, 246),
                            label: Text(' $size'),
                          ),
                        ),
                      );
                    }),
                ),
                ElevatedButton(onPressed: (){
                onTap();
                }, 
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50)
                ),
                child: 
                Row(
                  children: [
                    Spacer(),
                    _isExpanded? Column(
                      children: [
                        Icon(Icons.shopping_cart )
                      ],
                    ):
                    const Icon(Icons.shopping_cart),
                    const SizedBox(width: 10),
                    const Text('Add To Cart',
                    style: TextStyle(fontSize: 18),),
                    Spacer()
                  ],
                ) ),
                SizedBox(height: 10)
              ],
            ),
          )
        ],
      ),
    );
  }
}
