import 'package:flutter/material.dart';
import 'package:kitchen_control/models/recipes.dart';
import 'package:kitchen_control/screens/recipe_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';

class SearchScreen extends StatefulWidget {
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<Recipes> list = [
    Recipes(
      url: 'https://www.bbcgoodfood.com/recipes/classic-omelette',
      image: 'images/kitchen_control_logo.PNG',
      label: 'Fluffy Cheddar Omelette',
      ingredientLines: ['3 Free-Range Eggs', '30g Cheddar Cheese', '1 tbsp Butter', 'Salt & Black Pepper'],
    ),
    Recipes(
      url: 'https://www.bbcgoodfood.com/recipes/spinach-tomato-pasta',
      image: 'images/painting_logo.PNG',
      label: 'Spinach & Cherry Tomato Bowl',
      ingredientLines: ['2 cups Baby Spinach', '1 cup Cherry Tomatoes', '1 tbsp Olive Oil', 'Garlic & Herbs'],
    ),
    Recipes(
      url: 'https://www.bbcgoodfood.com/recipes/iced-latte',
      image: 'images/kitchen_control_logo.PNG',
      label: 'Iced Cold Brew Latte',
      ingredientLines: ['150ml Cold Brew Coffee', '120ml Fresh Milk', 'Ice Cubes'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            spacing_widget_20(),
            ListView.builder(
              physics: ScrollPhysics(),
              primary: false,
              shrinkWrap: true,
              itemCount: list.length,
              itemBuilder: (context, i) {
                return Container(
                  margin: EdgeInsets.only(top: 20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    color: Color(0xFF8FC1FF),
                  ),
                  child: Column(
                    children: [
                      spacing_widget_10(),
                      Center(
                        child: Text(
                          list[i].label.toString(),
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                      spacing_widget_10(),
                      InkWell(
                        child: list[i].image.toString().startsWith('http')
                            ? Image.network(list[i].image.toString(), height: 140)
                            : Image.asset(list[i].image.toString(), height: 140),
                        onTap: () => Navigator.pushNamed(
                          context,
                          RecipeScreen.routeName,
                          arguments: list[i],
                        ),
                      ),
                      spacing_widget_20(),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
