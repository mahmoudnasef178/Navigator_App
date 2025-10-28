import 'package:flutter/material.dart';
import 'package:navigator_app/widgets/list_prodect.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Navigator App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          SizedBox(height: 64),
          Expanded(child: ListProdect()),
        ],
      ),
    );
  }
}
