import 'package:flutter/material.dart';
import 'package:kitchen_control/models/household.dart';
import 'package:kitchen_control/screens/create_household_screen.dart';
import 'package:kitchen_control/screens/edit_household_screen.dart';
import 'package:kitchen_control/screens/join_household_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class AccountScreen extends StatefulWidget {
  static String routeName = "/account";

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  FirestoreService fsService = FirestoreService();

  removeUser(household, user) {
    showDialog<Null>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Confirmation'),
            content: Text('Are you sure you want to delete?'),
            actions: [
              TextButton(onPressed: () {
                setState(() {
                  household[0].users.removeAt(user);
                  fsService.removeUser(household[0].id, household[0].users);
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
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Share data"),
      ),
      body: StreamBuilder<List<Household>>(
        stream: fsService.getUserHousehold(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          else {
            if (snapshot.hasData && !snapshot.hasError) {
              print("No Error?" + snapshot.data.toString());
              if (snapshot.data!.isNotEmpty) {
                return Column(
                    children: [
                      spacing_widget_20(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(snapshot.data![0].name,
                            style: TextStyle(fontSize: 25),),
                          IconButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                context, EditHouseholdScreen.routeName,
                                arguments: snapshot.data![0]);
                          },
                              icon: Icon(Icons.edit)
                          )
                        ],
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
                                  title: Text(snapshot.data![0].users[i], style: TextStyle(fontSize: 18),),
                                  trailing: IconButton(
                                    icon: Icon(Icons.delete),
                                    onPressed: () {
                                      removeUser(snapshot.data!, i);
                                      //function to remove items in the category as well
                                    },
                                  ),
                                ),
                              );
                            },
                            itemCount: snapshot.data![0].users.length
                        ),
                      ),
                    ]
                );
              }
              else {
                return Column(
                  children: [
                    spacing_widget_20(),
                    Center(
                      child: Icon(
                        Icons.settings,
                        color: Color(0xFF4169E1),
                        size: 150,
                      ),
                    ),
                    spacing_widget_50(),
                    ListTileTheme(
                        iconColor: Color(0xFF4169E1),
                        textColor: Colors.black,
                        tileColor: Color(0xFFCD7F32),
                        style: ListTileStyle.list,
                        dense: true,
                        child: Card(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                  color: Colors.black
                              ),
                            ),
                            elevation: 6,
                            margin: EdgeInsets.all(10),
                            child: ListTile(
                                title: Text("Create a household", style: TextStyle(fontSize: 18)),
                                onTap: () => Navigator.pushNamed(context, CreateHouseholdScreen.routeName)
                            )
                        )
                    ),
                    ListTileTheme(
                        iconColor: Color(0xFF4169E1),
                        textColor: Colors.black,
                        tileColor: Color(0xFFCD7F32),
                        style: ListTileStyle.list,
                        dense: true,
                        child: Card(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                  color: Colors.black
                              ),
                            ),
                            elevation: 6,
                            margin: EdgeInsets.all(10),
                            child: ListTile(
                                title: Text("Join a household", style: TextStyle(fontSize: 18)),
                                onTap: () => Navigator.pushNamed(context, JoinHouseholdScreen.routeName)
                            )
                        )
                    ),
                  ],
                );
              }
            }
            else { //add this as streambuilder cannot potentially give a null value
              return Container();
            }
          }
        },
      )
    );
  }
}
