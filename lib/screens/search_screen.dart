import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kitchen_control/models/recipes.dart';

import 'package:kitchen_control/screens/recipe_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:http/http.dart' as http;

class SearchScreen extends StatefulWidget {

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Recipes> list = <Recipes>[];
  final url = "https://api.edamam.com/search?q=chicken&app_id=3dd55b55&app_key=d7c17896c4f796423f27de584b831c95&from=0&to=100&calories=591-722&health=alcohol-free";
  getApiData()async{
    var response =  await http.get(Uri.parse(url));
    Map json = jsonDecode(response.body);
    json['hits'].forEach((e){
      Recipes recipes = Recipes(
        url: e['recipe']['uri'],
        image: e['recipe']['image'],
        label: e['recipe']['label'],
        ingredientLines: e['recipe']['ingredientLines']
      );
      setState(() {
        list.add(recipes);
      });
    });
  }
  @override
  void initState() {
    super.initState();
    getApiData();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Search recipies..."
              ),
              keyboardType: TextInputType.text,
            ),
            spacing_widget_20(),
            GridView.builder(
              physics: ScrollPhysics(),
              shrinkWrap: true,
              primary: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1, //number of items displayed in one row
                crossAxisSpacing: 15,
                mainAxisSpacing: 15
            ),
              itemCount: list.length,
              itemBuilder: (context, i) {
              final x = list[i];
              return InkWell(
                onTap: () => Navigator.pushNamed(context, RecipeScreen.routeName,
                  arguments: x),
                child: Column(
                  children: [
                    Divider(
                      thickness: 10,
                      color: Color(0xFFCD7F32),
                    ),
                    spacing_widget_20(),
                    Center(
                      child: Text(x.label.toString(), style: TextStyle(fontSize: 20),),
                    ),
                    spacing_widget_10(),
                    Image.network(
                      x.image.toString(),
                      height: 250,
                    ),
                  ],
                )
              );
              },
            )
          ],
        ),
      ),
    );
  }
}
