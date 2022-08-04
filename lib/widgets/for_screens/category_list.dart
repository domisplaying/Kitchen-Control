import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/models/household.dart';
import 'package:kitchen_control/screens/edit_category_screen.dart';
import 'package:kitchen_control/screens/item_screen.dart';
import 'package:kitchen_control/services/auth_service.dart';
import 'package:kitchen_control/services/firestore_service.dart';

class CategoryList extends StatefulWidget {

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  FirestoreService fsService = FirestoreService();
  AuthService authService = AuthService();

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
    return StreamBuilder<List<Household>>(
      stream: fsService.getHouseholdMembers(),
      builder: (context, snapshotMembers) {
        return StreamBuilder<List<Category>>(
          stream: fsService.getCategories(authService.getCurrentUser()!.email),
          builder: (context, snapshot) {
            print("Here?: " + snapshot.data.toString());
            if (snapshotMembers.connectionState == ConnectionState.waiting ||
                snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            else {
              if (snapshotMembers.hasData && !snapshotMembers.hasError) {
                if (snapshotMembers.data!.isNotEmpty) {
                  return ListView.builder(
                      shrinkWrap: true,
                      itemCount: snapshotMembers.data![0].users.length,
                      itemBuilder: (context, i) {
                        return StreamBuilder<List<Category>>(
                            stream: fsService.getCategories(snapshotMembers.data![0].users[i]),
                            builder: (context, snapshot2) {
                              if (snapshot2.connectionState == ConnectionState.waiting) {
                                return Center(child: CircularProgressIndicator());
                              }
                              else {
                                print("snapshot 2: " + snapshot2.data![0].category.toString());
                                return ListTileTheme(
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
                                            title: Text(snapshot2.data![i].category, style: TextStyle(fontSize: 18),),
                                            trailing: Wrap(
                                                children: [
                                                  IconButton(
                                                    icon: Icon(Icons.edit),
                                                    onPressed: () =>
                                                        Navigator.pushNamed(context, EditCategoryScreen.routeName,
                                                            arguments: snapshot2.data![i]),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.delete),
                                                    onPressed: () {
                                                      removeItem(snapshot2.data![i].id);
                                                      //function to remove items in the category as well
                                                    },
                                                  ),
                                                ]
                                            ),
                                            onTap: () => Navigator.pushNamed(context, ItemScreen.routeName,
                                                arguments: snapshot2.data![i]),
                                          ),
                                        );
                                      },
                                      itemCount: snapshot2.data!.length
                                  ),
                                );
                              }
                            }
                        );
                      });
                }
                else {
                  print("Get from user without household");
                  AuthService authService = AuthService();
                  print(authService.getCurrentUser()!.email);
                  if (snapshot.data == null) {
                    return Container(
                        child: Text("Add some categories or something")
                    );
                  }
                  else {
                    return ListTileTheme(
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
                                title: Text(snapshot.data![i].category, style: TextStyle(fontSize: 18),),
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
                                          //function to remove items in the category as well
                                        },
                                      ),
                                    ]
                                ),
                                onTap: () => Navigator.pushNamed(context, ItemScreen.routeName,
                                    arguments: snapshot.data![i]),
                              ),
                            );
                          },
                          itemCount: snapshot.data!.length
                      ),
                    );
                  }
                }
              }
              else {
                print("There");
                return Container();
              }
            }
          });
        }
    );
  }
}
