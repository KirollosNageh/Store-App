import 'dart:developer';

import 'package:flowerstore/helper/show_snackBar.dart';
import 'package:flowerstore/models/product_model.dart';
import 'package:flowerstore/services/update_product.dart';
import 'package:flowerstore/widgets/custom_button.dart';
import 'package:flowerstore/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class UpdateProductPage extends StatefulWidget {
  UpdateProductPage({super.key});
  static const String routeName = 'update_product_page';

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  String? productName, productDescription, imageUrl, productPrice;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    ProductModel product =
        ModalRoute.of(context)!.settings.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text('Update Product', style: TextStyle(color: Colors.black)),
        ),
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 50),
                CustomTextfield(
                  hintText: "Product Name",
                  onChanged: (data) {
                    productName = data;
                  },
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hintText: "Product Description",
                  onChanged: (data) {
                    productDescription = data;
                  },
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hintText: "Product Price",
                  keyboardType: TextInputType.number,
                  onChanged: (data) {
                    productPrice = data;
                  },
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hintText: "Image URL",
                  onChanged: (data) {
                    imageUrl = data;
                  },
                ),
                SizedBox(height: 50),
                CustomButton(
                  text: "Update Product",
                  onPressed: () async {
                    isLoading = true;
                    setState(() {});

                    try {
                      await updateProduct(product);
                      ShowSnackBarMessage(
                        context,
                        "Product updated successfully",
                      );
                    } catch (e) {
                      print("Error updating product: $e");
                      log("Error updating product: $e");

                      ShowSnackBarMessage(
                        context,
                        "Failed to update product${e.toString()}",
                      );
                    }
                    isLoading = false;
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> updateProduct(ProductModel product) async {
    await UpdateProductService().updateProduct(
      title: productName == null ? product.title : productName!,
      price: productPrice == null ? product.price : productPrice!,
      description: productDescription == null
          ? product.description
          : productDescription!,
      image: imageUrl == null ? product.image : imageUrl!,
      category: product.category,
      id: product.id,
    );
  }
}
