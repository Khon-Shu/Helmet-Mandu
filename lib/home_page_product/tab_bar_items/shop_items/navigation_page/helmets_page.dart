import 'package:flutter/material.dart';
import 'package:helemet_mandu/global_variables.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop_items/navigation_page/helmets/details_page.dart';
import 'package:helemet_mandu/home_page_product/tab_bar_items/shop_items/navigation_page/helmets/list_pages.dart';

class HelmetsPage extends StatefulWidget {
  const HelmetsPage({super.key});

  @override
  State<HelmetsPage> createState() => _HelmetsPageState();
}

class _HelmetsPageState extends State<HelmetsPage> {
   final List<String> _brand = [
    'All',
    'AGV',
    'KYT',
    'LS2',
    'BILMOLA',
  ];
  final List<String> _types =[
    'All',
    'Full Face',
    'Open Face',
  ];
  late String selectedfilters;
   String helmet_filters = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedfilters = _brand[0];
  }
  @override
  Widget build(BuildContext context) {
     final filterproducts = selectedfilters == 'All'
        ? products
        : products
            .where((product) => product['brand'] == selectedfilters)
            .toList();
             final int itemsPerRow = 2;
    final int rowCount = (filterproducts.length / itemsPerRow).ceil();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Helmets Collection'),
      ),
      body:  Column(
        children: [
          SizedBox(
            height: 75,
            child: Container(
              alignment: AlignmentDirectional(50, 60) ,
              child: ListView.builder(
            
                scrollDirection: Axis.horizontal,
                itemCount: _types.length,
                itemBuilder: (context, index){
                  final helmets_type = _types[index];
                  return Container(
                    padding: const EdgeInsets.all(5),
                   
                    child: GestureDetector(
                      onTap: (){
                      setState(() {
                        helmet_filters =  helmets_type;
                      });
                      }
                      ,
                      child: Chip(
                        backgroundColor: helmets_type == helmet_filters? const Color.fromARGB(255, 242, 34, 19): Colors.white,
                        label: Text(helmets_type,
                        style: TextStyle(
                          color: helmets_type == helmet_filters? Colors.white: Colors.black
                        ),
                        )
                      ),
                    ),
                  );
                }),
            ),
          ),
          SizedBox(
              height: 75,
              child: ListView.builder(
                padding: const EdgeInsets.all(5),
                scrollDirection: Axis.horizontal,
                itemCount: _brand.length,
                itemBuilder: (context, index) {
                  final filters = _brand[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedfilters = filters;
                        });
                      },
                      child: Chip(
                        backgroundColor: filters == selectedfilters
                            ? Theme.of(context).colorScheme.primary
                            : const Color.fromRGBO(255, 255, 255, 1),
                        label: Text(
                          filters,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: filters == selectedfilters
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
      
        Expanded(
          child: ListView.builder(
            itemCount: rowCount,
            itemBuilder: (context, rowIndex) {
              final int start = rowIndex * itemsPerRow;
              final int end = (start + itemsPerRow) > filterproducts.length
                  ? filterproducts.length
                  : (start + itemsPerRow);
              final rowItems = filterproducts.sublist(start, end);

              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < rowItems.length; i++) ...[
                        Expanded(
                          child: Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ProductDetails(product: rowItems[i]),
                                    ),
                                  );
                                },
                                child: ProductList(
                                  title: rowItems[i]['title'] as String,
                                  price: rowItems[i]['price'] as double,
                                  image: (rowItems[i]['imageUrl'] as List)[0],
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (i != rowItems.length - 1)
                          const VerticalDivider(
                            thickness: 1,
                            color: Colors.black,
                            width: 20,
                          ),
                      ],
                    ],
                  ),
                  const Divider(
                    thickness: 1,
                    color: Colors.black,
                    height: 20,
                  ),
                ],
              );
            },
          ),
        ),
          ],
      ),
    );
  }
}