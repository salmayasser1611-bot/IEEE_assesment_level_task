import 'package:flutter/material.dart';
import 'package:tasks/services/api_manager.dart';

import '../../models/product.dart';
import '../product_detailed_screen/product_detailed_screen.dart';
import 'widgets/product_item.dart';

class ProductsScreen extends StatefulWidget {

  ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
 List<Products>? products;
 String? errorMessage;
@override void initState(){
  super.initState();
 getProducts();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Products",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black
          ),

        ),
      ),
      body: buildScreenBody(),
    );
  }
  Future<void> getProducts()async{
  errorMessage=null;
  setState(() {});
  try{
  products=await ApiManager.getProducts();
  }
  catch(e){
    errorMessage=e.toString();
  }
  }
  Widget buildScreenBody(){
  if(errorMessage!=null){
    return Center(child: Column(
      children: [
        Text(errorMessage??""),
        ElevatedButton(onPressed: (){
          getProducts();
          setState(() {});
        }, child: Text("Retry"))
      ],
    ),);
  }
  if(products==null){
    return Center(child: CircularProgressIndicator(),);
  }
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: ListView.builder(
          itemBuilder: (context, index) =>
              ProductItem(
                  onProductClick: (){
                    Navigator.pushNamed(context,
                      ProductDetailedScreen.routeName,
                    arguments: products![index]);
                  }
                  ,product: products![index]),
          itemCount: products?.length,
        ),
      ),
    ],
  );
  }

}

