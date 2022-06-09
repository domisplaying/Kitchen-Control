import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/edit_category_screen.dart';
import 'package:kitchen_control/screens/item_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';

class CategoryList extends StatefulWidget {

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  FirestoreService fsService = FirestoreService();

  void removeItem(String id) {
    showDialog<Null>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Confirmation'),
            content: Text('Are you sure you want to delete?'),
            actions: [
              TextButton(onPressed: () {
                setState(() {
                  fsService.removeCategory(id);
                });
                Navigator.of(context).pop();
              }, child: Text('Yes')),
              TextButton(onPressed: () {
                Navigator.of(context).pop();
              }, child: Text('No')),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Category>>(
      stream: fsService.getCategories(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        else {
          return ListView.separated(
            shrinkWrap: true,
            itemBuilder: (ctx, i) {
              return ListTile(
                title: Text(snapshot.data![i].category),
                trailing: Wrap(
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () =>
                          Navigator.pushNamed(context, EditCategoryScreen.routeName,
                          arguments: snapshot.data![i]),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        removeItem(snapshot.data![i].id);
                      },
                    ),
                  ]
                ),
                onTap: () => Navigator.pushNamed(context, ItemScreen.routeName,
                arguments: snapshot.data![i]),
              );
            },
            separatorBuilder: (ctx, i) {
              return Divider(height: 3, color: Colors.blueGrey,);
            },
            itemCount: snapshot.data!.length
          );
        }
      },
    );
  }
}
