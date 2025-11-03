import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PageOne(),
    );
  }
}

class PageOne extends StatefulWidget {
  const PageOne({super.key});

  @override
  State<PageOne> createState() => _PageOneState();
}

class _PageOneState extends State<PageOne> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Page One"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Enter name",
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _ageController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: "The name",
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _ageController.text = _nameController.text;
                });
              },
              child: const Text("Show Name"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PageTwo(name: _nameController.text),
                  ),
                );
              },
              child: const Text("Go to Page Two"),
            ),
          ],
        ),
      ),
    );
  }
}

class PageTwo extends StatelessWidget {
  final String name;

  const PageTwo({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Page Two"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: name,
          ),
        ),
      ),
    );
  }
}
