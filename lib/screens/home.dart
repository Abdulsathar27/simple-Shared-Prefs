import 'package:flutter/material.dart';
import 'package:share2/services/shared_prefs_service.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController nameController = TextEditingController();

  String? savedName;

  @override
  void initState() {
    super.initState();
    loadName();
  }

  Future<void> loadName() async {
    final name = await SharedPrefsService.getName();
    setState(() {
      savedName = name;
    });
  }

  Future<void> saveName() async {
    await SharedPrefsService.saveName(nameController.text);
    loadName();
  }

  Future<void> clearname() async {
    await SharedPrefsService.clearName();
    loadName();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SharedPrefs clean Exmple")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child:  Column(
          children: [
            TextField(
              controller: nameController,
              decoration:  const InputDecoration(labelText: 'Enter Name'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: saveName, child: const Text('Save Name')),
            ElevatedButton(onPressed: clearname, child: const Text('clear Name')),
            const SizedBox(height: 30,),
            Text(savedName == null
            ? "No name saved"
            :"saved name : $savedName",
            style:  const TextStyle(fontSize: 20),
            )
          ],
        ),
         ),
    );
  }
}
