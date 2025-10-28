import 'package:flutter/material.dart';
import 'package:navigator_app/model/product_Model.dart';
import 'package:navigator_app/views/Details_View.dart';

class ListProdect extends StatelessWidget {
  ListProdect({super.key});

  final List<ProdectModel> prodect = [
    ProdectModel(
      prodectName: "Burger",
      descreption:
          "Juicy, perfectly seasoned beef patty grilled to perfection, layered with melted cheese, fresh lettuce, tomato, and our special sauce — all inside a soft, fluffy bun. Pure satisfaction in every bite!",
      price: 25,
      image: "assets/images/Cheeseburger.png",
    ),
    ProdectModel(
      prodectName: "Crepe",
      descreption:
          "Thin and delicious golden crepe, filled with your choice of sweet or savory flavors. A perfect treat made just the way you like it!",
      price: 20,
      image: "assets/images/crepe.png",
    ),
    ProdectModel(
      prodectName: "Pizza",
      descreption:
          "Crispy on the outside, soft on the inside — topped with rich tomato sauce, melted mozzarella, and your favorite fresh toppings. Every slice is a piece of happiness!",
      price: 22,
      image: "assets/images/pizza.png",
    ),
    ProdectModel(
      prodectName: "Pasta",
      descreption:
          "Authentic Italian pasta cooked to perfection, served with creamy or tomato-based sauce, and topped with aromatic herbs and Parmesan cheese. Comfort food at its finest!",
      price: 15,
      image: "assets/images/pasta.png",
    ),
    ProdectModel(
      prodectName: "Waffle",
      descreption:
          "Crispy on the outside and fluffy on the inside — served with chocolate, fruits, or ice cream. A sweet delight that makes every moment special!",
      price: 10,
      image:
          "assets/images/depositphotos_59749483-stock-photo-belgian-waffles.jpg",
    ),
    ProdectModel(
      prodectName: "Donuts",
      descreption:
          "Soft, golden rings of dough fried to perfection and coated with sugar, chocolate, or creamy glaze. A classic treat you can’t resist!",
      price: 8,
      image: "assets/images/donates.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GridView.builder(
        itemCount: prodect.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 24,

          crossAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetailsView(prodectModel: prodect[index]),
                ),
              );
            },
            child: Column(
              children: [
                Container(
                  height: 130,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: Image.asset(prodect[index].image, fit: BoxFit.fill),
                ),
                SizedBox(height: 8),
                Text(
                  prodect[index].prodectName,
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
