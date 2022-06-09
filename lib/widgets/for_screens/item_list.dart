import 'package:flutter/material.dart';

class ItemList extends StatefulWidget {

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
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
                          onPressed: () => Navigator.pushNamed(context, EditCategoryScreen.routeName,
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
