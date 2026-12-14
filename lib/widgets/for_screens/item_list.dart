import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/add_item_screen.dart';
import 'package:kitchen_control/screens/edit_item_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class ItemList extends StatefulWidget {

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
  FirestoreService fsService = FirestoreService();

  void removeItem(category, id) {
    showDialog<Null>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Confirmation'),
            content: Text('Are you sure you want to delete?'),
            actions: [
              TextButton(onPressed: () {
                setState(() {
                  category.itemNames.removeAt(id);
                  category.itemQuantities.removeAt(id);
                  category.imageUrl.removeAt(id);
                  fsService.updateItem(category.id, category.itemNames,
                      category.itemQuantities, category.imageUrl);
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
  void editScreen(category, id) {
    List forEdit = [];
    forEdit.add(category);
    forEdit.add(id);
    print(forEdit);
    Navigator.of(context).pushReplacementNamed(
        EditItemScreen.routeName,
        arguments: forEdit);
  }

  @override
  Widget build(BuildContext context) {
    Category selectedCategory = ModalRoute.of(context)?.settings.arguments as Category;
    print(selectedCategory.category);

    return Column(
      children: [
        spacing_widget_20(),
        Center(
            child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    shape: StadiumBorder(),
                    minimumSize: Size(180, 50),
                    backgroundColor: Colors.white,
                    foregroundColor: Color(0XFF898989)
                ),
                onPressed: () =>
                    Navigator.of(context).pushReplacementNamed(
                        AddItemScreen.routeName,
                        arguments: selectedCategory),
                icon: Icon(
                  Icons.add,
                  color: Color(0XFF4169E1),
                ),
                label: Text("Add Item"))
        ),
        spacing_widget_50(),
        ListTileTheme(
          iconColor: Color(0xFF4169E1),
          textColor: Colors.black,
          tileColor: Color(0xFFCD7F32),
          style: ListTileStyle.list,
          dense: true,
          child: ListView.builder(
              shrinkWrap: true,
              itemBuilder: (ctx, i) {
                return Card(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: Colors.black
                    ),
                  ),
                  elevation: 6,
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    leading: selectedCategory.imageUrl[i].toString().startsWith('http')
                        ? Image.network(selectedCategory.imageUrl[i], height: 40)
                        : Image.asset(selectedCategory.imageUrl[i], height: 40),
                    title: Text(selectedCategory.itemNames[i] + " : " +
                        selectedCategory.itemQuantities[i].toString(),
                      style: TextStyle(fontSize: 18),),
                    trailing: Wrap(
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () =>
                                editScreen(selectedCategory, i),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              removeItem(selectedCategory, i);
                            },
                          ),
                        ]
                    ),
                    onTap: () =>
                        editScreen(selectedCategory, i)
                  ),
                );
              },
              itemCount: selectedCategory.itemNames.length
          ),
        ),
      ],
    );
  }
}