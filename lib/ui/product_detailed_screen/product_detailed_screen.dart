import 'package:flutter/material.dart';
import 'package:tasks/models/product.dart';

class ProductDetailedScreen extends StatelessWidget {
  static String routeName="product_detailed_screen";
 late Products product ;
  ProductDetailedScreen();

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    product=ModalRoute.of(context)?.settings.arguments as Products;
    return Scaffold(
      appBar: AppBar(
        title: Text(
            product.title??"",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black
          ),
        ),
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: width*0.02,
          vertical: height*0.01
        ),
        child: Column(
          spacing: height*0.02,
          crossAxisAlignment:CrossAxisAlignment.start ,
          children: [
            Container(
              width: double.infinity,
              height: 250,
              child: Image.network(product.images?.first??""),
            ),
            Text(product.title??"",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),),
            Row(
              spacing:  width*0.02,
              children: [
                Text(
                  product.brand??"",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  spacing: width*0.01,
                  children: [
                    Icon(Icons.star,color: Colors.yellowAccent,),
                    Text(
                        product.rating.toString(),
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    )

                  ],
                )
              ]
            ),
            Flexible(
              child: Text(
                product.description??"",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )

          ]
        ),
      ),
    );
  }
}
