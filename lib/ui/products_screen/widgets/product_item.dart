import 'package:flutter/material.dart';
import 'package:tasks/models/product.dart';

class ProductItem extends StatelessWidget {
  final Products product;
 final VoidCallback onProductClick;
  const ProductItem({ required this.product, required this.onProductClick});

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    return InkWell(
      onTap: onProductClick,
      child: Card(
        margin: EdgeInsets.symmetric(
          horizontal:width*0.02 ,
          vertical: height*0.01
        ),
        child: ListTile(
          leading: Image.network(product.thumbnail??""),
          title: Text(product.title??"",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),),
          subtitle: Text(
              product.price.toString(),
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),),
          trailing: IconButton(
              onPressed:
              (){},
              icon: Icon(
                color: Colors.grey,
                  Icons.arrow_forward_ios)),
        ),
      ),
    );
  }
}