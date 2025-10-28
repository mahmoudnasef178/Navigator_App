import 'package:flutter/material.dart';
import 'package:navigator_app/model/product_Model.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key, required this.prodectModel});
  final ProdectModel prodectModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text("Details", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          SizedBox(height: 32),
          Container(
            height: 200,
            width: double.infinity,
            child: Image.asset(prodectModel.image),
          ),
          SizedBox(height: 32),
          Divider(),
          SizedBox(height: 8),
          Text(
            "Price :  ${prodectModel.price}",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Divider(),
          SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Text(
              "Description : \n${prodectModel.descreption}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }

  Container Divider() =>
      Container(height: 1, width: double.infinity, color: Colors.black);
}
