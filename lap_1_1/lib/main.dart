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
              decoration: const InputDecoration(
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

class PageTwo extends StatefulWidget {
  final String name;

  const PageTwo({super.key, required this.name});

  @override
  State<PageTwo> createState() => _PageTwoState();
}

class _PageTwoState extends State<PageTwo> {
  final List<ListItem> lists = [
    ListItem(title: 'home', subtitle: 'goes to the home page', iconData: Icons.home),
    ListItem(title: 'settings', subtitle: 'goes to the settings page', iconData: Icons.settings)
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Page Two"),
      ),
      body: ListView.builder(
        itemCount: lists.length,
        itemBuilder: (context, index){
          return ListTile(
            title: Text(lists[index].title),
            subtitle: Text(lists[index].subtitle),
            leading: Icon(lists[index].iconData),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ThirdPage(listItem: lists[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ThirdPage extends StatelessWidget {
  final ListItem listItem;
  const ThirdPage({super.key,required this.listItem});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(listItem.title),
      ),
      body: Center(
        child: Text(listItem.subtitle),
      ),
    );
  }
}

class ListItem{
  final String title;
  final String subtitle;
  final IconData iconData;
  ListItem({
    required this.title,
    required this.subtitle,
    required this.iconData,
  });

}
