import 'package:crud_project/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var box = Hive.box("students");

  final TextEditingController name = TextEditingController();
  final TextEditingController age = TextEditingController();
  final TextEditingController address = TextEditingController();

  int? editingIndex;
  String username = "";

  @override
  void initState() {
    super.initState();
    get();
  }

  void get() async {
    final prfs = await SharedPreferences.getInstance();
    setState(() {
      username = prfs.getString("username") ?? "";
    });
  }

  void add() {
    if (name.text.isEmpty || age.text.isEmpty || address.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter the datas")),
      );
      return;
    }

    box.add({
      "name": name.text,
      "age": age.text,
      "address": address.text,
    });

    name.clear();
    age.clear();
    address.clear();

    setState(() {});
  }

  void delete(int index) {
    box.deleteAt(index);
    setState(() {});
  }

  void edit(int index) {
    var data = box.getAt(index);

    name.text = data["name"];
    age.text = data["age"];
    address.text = data["address"];

    editingIndex = index;

    setState(() {});
  }

  void updateData() {
    if (editingIndex == null) return;

    if (name.text.isEmpty || age.text.isEmpty || address.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fill all fields")),
      );
      return;
    }

    box.putAt(editingIndex!, {
      "name": name.text,
      "age": age.text,
      "address": address.text,
    });

    name.clear();
    age.clear();
    address.clear();

    editingIndex = null;

    setState(() {});
  }

  void logout()async{
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(username),
      actions: [
        IconButton(onPressed: logout, icon: Icon(Icons.logout))
      ],),
      
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: name,
                decoration:  InputDecoration(labelText: "NAME",
               
                ),
              
              ),
               SizedBox(height: 10),
              TextField(
                controller: age,
                decoration:  InputDecoration(labelText: "AGE"),
              ),
               SizedBox(height: 10),
              TextField(
                controller: address,
                decoration:  InputDecoration(labelText: "ADDRESS"),
              ),
               SizedBox(height: 10),
              ElevatedButton(
                onPressed: editingIndex == null ? add : updateData,
                child: Text(editingIndex == null ? "Add" : "Update"),
              ),
               Expanded(
              child: ListView.builder(
                itemCount: box.length,
                itemBuilder: (context, index) {

                  var data = box.getAt(index);

                  return ListTile(
                    

                    title: Text(data["name"]),
                    subtitle: Text(" Age : ${data["age"]}  address : ${data["address"]}"),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            edit(index);
                          },
                        ),

                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            delete(index);
                          },
                        ),

                      ],
                    ),

                  );
                },
              ),
            ),

            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    name.dispose();
    age.dispose();
    address.dispose();
    super.dispose();
  }
}
