import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/models/household.dart';
import 'package:kitchen_control/screens/add_category_screen.dart';
import 'package:kitchen_control/screens/create_household_screen.dart';
import 'package:kitchen_control/screens/edit_category_screen.dart';
import 'package:kitchen_control/screens/item_screen.dart';
import 'package:kitchen_control/services/auth_service.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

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
              TextButton(
                  onPressed: () {
                    setState(() {
                      fsService.removeCategory(id);
                    });
                    Navigator.of(context).pop();
                  },
                  child: Text('Yes')),
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('No')),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Household>>(
        stream: fsService.getHouseholdMembers(),
        builder: (context, snapshotMembers) {
          if (snapshotMembers.hasData && !snapshotMembers.hasError) {
            if (snapshotMembers.data!.isNotEmpty) {
              print("A1");
              print(snapshotMembers);
              return Column(
                children: [
                Center(
                    child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                            shape: StadiumBorder(),
                            minimumSize: Size(180, 50),
                            primary: Colors.white,
                            onPrimary: Color(0XFF898989)
                        ),
                        onPressed: () => Navigator.of(context).pushReplacementNamed(AddCategoryScreen.routeName),
                        icon: Icon(
                          Icons.add,
                          color: Color(0XFF4169E1),
                        ),
                        label: Text("Create Category"))
                ),
                spacing_widget_50(),
                ListView.builder(
                    shrinkWrap: true,
                    itemCount: snapshotMembers.data![0].users.length,
                    itemBuilder: (context, i) {
                      return StreamBuilder<List<Category>>(
                          stream: fsService
                              .getCategories(snapshotMembers.data![0].users[i]),
                          builder: (context, snapshot2) {
                            if (snapshot2.connectionState ==
                                ConnectionState.waiting) {
                              return Center(child: CircularProgressIndicator());
                            } else {
                              print("A2");
                                if (snapshot2.hasData && !snapshot2.hasError) {
                                  if (snapshot2.data!.isNotEmpty) {
                                    print("snapshot 2: " +
                                        snapshot2.data![0].category.toString());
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
                                                side: BorderSide(color: Colors.black),
                                              ),
                                              elevation: 6,
                                              margin: EdgeInsets.all(10),
                                              child: ListTile(
                                                title: Text(
                                                  snapshot2.data![i].category,
                                                  style: TextStyle(fontSize: 18),
                                                ),
                                                trailing: Wrap(children: [
                                                  IconButton(
                                                    icon: Icon(Icons.edit),
                                                    onPressed: () =>
                                                        Navigator.pushNamed(
                                                            context,
                                                            EditCategoryScreen
                                                                .routeName,
                                                            arguments:
                                                            snapshot2.data![i]),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.delete),
                                                    onPressed: () {
                                                      removeItem(snapshot2.data![i].id);
                                                      //function to remove items in the category as well
                                                    },
                                                  ),
                                                ]),
                                                onTap: () => Navigator.pushNamed(
                                                    context, ItemScreen.routeName,
                                                    arguments: snapshot2.data![i]),
                                              ),
                                            );
                                          },
                                          itemCount: snapshot2.data!.length),
                                    );
                                  }
                                  else {
                                    return Container(); //add some categories or something
                                  }
                                }
                                else { //so that stream builder is not null
                                  return Container();
                                }
                            }
                          });
                    }),
                ],
              );
            } else {
              return Column(
                children: [
                  Center(
                      child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              shape: StadiumBorder(),
                              minimumSize: Size(180, 50),
                              primary: Colors.white,
                              onPrimary: Color(0XFF898989)
                          ),
                          onPressed: () => Navigator.of(context).pushReplacementNamed(CreateHouseholdScreen.routeName),
                          icon: Icon(
                            Icons.add,
                            color: Color(0XFF4169E1),
                          ),
                          label: Text("Create Household"))
                  ),
                  spacing_widget_50(),
                ],
              );
            }
          } else { //so that stream builder is not null
            return Container();
          }
        });
  }
}
