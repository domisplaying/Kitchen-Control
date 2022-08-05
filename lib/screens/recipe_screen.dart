import 'package:flutter/material.dart';
import 'package:kitchen_control/models/recipes.dart';
import 'package:kitchen_control/screens/web_page_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';

class RecipeScreen extends StatelessWidget {
  static String routeName = "/recipe";

  @override
  Widget build(BuildContext context) {
    Recipes selectedRecipe = ModalRoute.of(context)?.settings.arguments as Recipes;
    List ingredients = selectedRecipe.ingredientLines!;

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedRecipe.label.toString()),
      ),
      body: Container(
        padding: EdgeInsets.all(50),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Image.network(
                  selectedRecipe.image.toString(),
                  height: 200,
                ),
              ),
              spacing_widget_20(),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Ingredients", style: TextStyle(fontSize: 25),)),
              spacing_widget_20(),
              Divider(
                thickness: 10,
                color: Color(0xFFCD7F32),
              ),
              spacing_widget_20(),
              ListView.builder(
                shrinkWrap: true,
                itemCount: ingredients.length,
                itemBuilder: (context, i) {
                  return Column(
                    children: [
                      Text((i + 1).toString() + ". " + ingredients[i].toString(), style: TextStyle(fontSize: 20)),
                      spacing_widget_10()
                    ],
                  );
                }
              ),
              spacing_widget_10(),
              InkWell(
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Steps", style: TextStyle(fontSize: 25),)),
                onTap: () {
                  Navigator.pushNamed(context, WebPageScreen.routeName, arguments: selectedRecipe.url);
                },
              ),
              spacing_widget_20(),
              Divider(
                thickness: 10,
                color: Color(0xFFCD7F32),
              ),
            ],
          ),
        ),
      )
    );
  }
}
