import 'package:flutter/material.dart';
import 'package:kitchen_control/providers/categories_list.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:provider/provider.dart';

import '../models/categories.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    CategoryList myCategories = Provider.of<CategoryList>(context);
    Category latestCategory = myCategories.getLatestCategory();

    return Column(
      children: [
        spacing_widget_20(),
        Center(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              shape: StadiumBorder(),
              minimumSize: Size(180, 50),
              primary: Colors.white,
              onPrimary: Color(0XFF898989)
            ),
            onPressed: () => print("Created category"), 
            icon: Icon(
              Icons.add,
              color: Color(0XFF4169E1),
              ),
            label: Text("Create Category"))
        ),
<<<<<<< HEAD
        spacing_widget_20(),
        ListView.builder(
            itemBuilder: (ctx, i) {
              Category currentCategory = myCategories.getCategoryList() [i];
              return Center(
                child: Text(currentCategory.title),
              );
            })
=======
>>>>>>> parent of a666917 (Categories provider and model class)
      ],
    );
  }
}
