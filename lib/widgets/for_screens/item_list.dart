import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/models/item.dart';
import 'package:kitchen_control/screens/add_item_screen.dart';
import 'package:kitchen_control/screens/edit_item_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';

class ItemList extends StatefulWidget {

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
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
                  fsService.removeItem(id);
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
    Category selectedCategory = ModalRoute.of(context)?.settings.arguments as Category;
    print(selectedCategory.category);

    return StreamBuilder<List<Item>>(
      stream: fsService.getItems(selectedCategory.category),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        else {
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
                      onPressed: () =>
                          Navigator.of(context).pushReplacementNamed(AddItemScreen.routeName,
                              arguments: selectedCategory),
                      icon: Icon(
                        Icons.add,
                        color: Color(0XFF4169E1),
                      ),
                      label: Text("Add Item"))
              ),
              ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (ctx, i) {
                    return ListTile(
                      title: Text(snapshot.data![i].item + " : " + snapshot.data![i].quantity.toString()),
                      trailing: Wrap(
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit),
                              onPressed: () => Navigator.pushNamed(context, EditItemScreen.routeName,
                                  arguments: snapshot.data![i]
                                 ),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete),
                              onPressed: () {
                                removeItem(snapshot.data![i].id);
                              },
                            ),
                          ]
                      ),
                      onTap: () => Navigator.pushNamed(context, EditItemScreen.routeName,
                          //arguments: snapshot.data![i]
                     ),
                    );
                  },
                  separatorBuilder: (ctx, i) {
                    return Divider(height: 3, color: Colors.blueGrey,);
                  },
                  itemCount: snapshot.data!.length
              ),
            ],
          );
        }
      },
    );
  }
}
