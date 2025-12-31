import 'dart:collection';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
      final List<String> items =[
          'Helmet',
          'Bags',
          'Gloves',
          'Tyres',
          'Accessories'
          ];
    String? selectedValue;
    final ImagePicker _picker = ImagePicker();
    final _brand = TextEditingController();
    final _type = TextEditingController();
     final  _category = TextEditingController();
     final  _sizeController = TextEditingController();
     final  _nameController = TextEditingController();
     final  _priceController = TextEditingController();
     final  _quantityController = TextEditingController();
     List<XFile> _selectedImages = [];
      final border =OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    );
   Future<void> addProduct()async{
    if( selectedValue == null || _category.text.trim().isEmpty 
    || _nameController.text.trim().isEmpty || _priceController.text.trim().isEmpty ||
      _quantityController.text.trim().isEmpty || _brand.text.trim().isEmpty || _type.text.trim().isEmpty ||
      _sizeController.text.trim().isEmpty || _selectedImages == null || _selectedImages!.isEmpty
    ){
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please Enter all Field')));
     return;
    }
    try{
      List <String> imageUrls = [];
      for (XFile images in _selectedImages! ){
          final fileName = DateTime.now().millisecondsSinceEpoch.toString();
           final imageref = FirebaseStorage.instance.ref().child('product_images/$fileName.jpg');
           await imageref.putFile(File(images.path));
           final url = await imageref.getDownloadURL();
           imageUrls.add(url);
      }
      List<String> _parsecSizes = _sizeController.text
                  .split(',')
                  .map((e)=> e.trim())
                  .where((e) => e.isNotEmpty)
                  .cast<String>()
                  .toList();
    await FirebaseFirestore.instance.collection('products').doc().set({
        "product_name" : _nameController.text.trim(),
        "product_price" : _priceController.text.trim(),
        "product_quantity" : _quantityController.text.trim(),
        "product_category" : selectedValue,
        "product_size" : _parsecSizes,
        "product_brand": _brand.text.trim(),
        "product_type": _type.text.trim(),
        "product_images": imageUrls,
    });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Product Added Sucessfully')));
    }
     catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
   }
   Future<void> pickimage() async{
    final List<XFile> images = await _picker.pickMultiImage();
    if (images != null) {
    setState(() {
      _selectedImages = images.take(5).toList(); // Allow up to 5
    });
   }
   else if (images != null) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('You can upload up to 5 images only'),
    ));
   }
   }

 
  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Add Products',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(border: border),
              hint: Text('Select a Category', style: TextStyle(fontSize: 16)),
              value: selectedValue,
              items: items.map((item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedValue = value;
                  _category.text = value!;
                });
              },
            ),
            SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(hintText: 'Product Name', border: border),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _brand,
              decoration: InputDecoration(hintText: 'Brand Name', border: border),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _type,
              decoration: InputDecoration(hintText: 'Product Type', border: border),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'Product Price', border: border),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'Product Quantity', border: border),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _sizeController,
              decoration: InputDecoration(hintText: "Enter Sizes separated by ','", border: border),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: pickimage,
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: _selectedImages.isNotEmpty
                    ? ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _selectedImages.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Image.file(
                              File(_selectedImages[index].path),
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      )
                    : Center(child: Text('Tap to select images')),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ButtonStyle(
                minimumSize: WidgetStatePropertyAll(Size(double.infinity, 50)),
                backgroundColor: WidgetStatePropertyAll(Colors.red),
              ),
              onPressed: () async {
                await addProduct();
                setState(() {
                  _nameController.clear();
                  _priceController.clear();
                  _quantityController.clear();
                  _sizeController.clear();
                  _brand.clear();
                  _type.clear();
                  selectedValue = null;
                  _selectedImages.clear();
                });
              },
              child: Text(
                'Add Product',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            SizedBox(height: 40), // extra bottom space to avoid overflow
          ],
        ),
      ),
    ),
  );
}

  }
   
