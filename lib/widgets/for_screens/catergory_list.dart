import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/services/firestore_service.dart';

class CategoryList extends StatefulWidget {

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  FirestoreService fsService = FirestoreService();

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
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () {
                    print("Delete me");
                  },
                ),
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
