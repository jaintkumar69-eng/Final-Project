import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../model/User_Model.dart';

class CrudScreen extends StatefulWidget {
  const CrudScreen({super.key});

  @override
  State<CrudScreen> createState() => _CrudScreenState();
}

class _CrudScreenState extends State<CrudScreen> {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  // ================= ADD USER =================

  void showAddDialog() {
    TextEditingController name = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add User"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: InputDecoration(labelText: "Name"),
              ),

              SizedBox(height: 10),

              TextField(
                controller: email,
                decoration: InputDecoration(labelText: "Email"),
              ),

              SizedBox(height: 10),

              TextField(
                controller: password,
                decoration: InputDecoration(labelText: "Password"),
              ),
            ],
          ),

          actions: [
            ElevatedButton(
              onPressed: () async {
                UserModel user = UserModel(
                  name: name.text,
                  email: email.text,
                  password: password.text,
                );

                await firestore.collection("Users").add(user.toJson());

                Navigator.pop(context);

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("User Added")));
              },
              child: Text("Add"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
          ],
        );
      },
    );
  }

  // ================= UPDATE USER =================

  void showUpdateDialog(UserModel user) {
    TextEditingController name = TextEditingController(text: user.name);

    TextEditingController email = TextEditingController(text: user.email);

    TextEditingController password = TextEditingController(text: user.password);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Update User"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: InputDecoration(labelText: "Name"),
              ),

              SizedBox(height: 10),

              TextField(
                controller: email,
                decoration: InputDecoration(labelText: "Email"),
              ),

              SizedBox(height: 10),

              TextField(
                controller: password,
                decoration: InputDecoration(labelText: "Password"),
              ),
            ],
          ),

          actions: [
            ElevatedButton(
              onPressed: () async {
                await firestore.collection("Users").doc(user.id).update({
                  "name": name.text,
                  "email": email.text,
                  "password": password.text,
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("User Updated")));
              },
              child: Text("Update"),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
          ],
        );
      },
    );
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CRUD Screen"), backgroundColor: Colors.blue),

      // ================= ADD BUTTON =================
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          showAddDialog();
        },
        child: Icon(Icons.add),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: firestore.collection("Users").snapshots(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Something went wrong"));
          }

          List docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(child: Text("No Users Found"));
          }

          return ListView.builder(
            itemCount: docs.length,

            itemBuilder: (context, index) {
              var data = docs[index];

              UserModel user = UserModel.fromJson(
                data.data() as Map<String, dynamic>,
                data.id,
              );

              return Card(
                margin: EdgeInsets.all(10),

                child: ListTile(
                  leading: CircleAvatar(child: Icon(Icons.person)),

                  title: Text(user.name ?? ""),

                  subtitle: Text(user.email ?? ""),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      // UPDATE
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          showUpdateDialog(user);
                        },
                      ),

                      // DELETE
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await firestore
                              .collection("Users")
                              .doc(user.id)
                              .delete();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("User Deleted")),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
