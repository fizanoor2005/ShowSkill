import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';





class NewScreen extends StatefulWidget {
  const NewScreen({super.key});

  @override
  _NewScreenState createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  List<String> sections = [];

  void _addSection(String newSection) {
    setState(() {
      sections.add(newSection);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Portfolio'),
      ),
      body: ListView.builder(
        itemCount: sections.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(sections[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newSection = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NewSectionPage(),
            ),
          );
          if (newSection != null) {
            _addSection(newSection);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class NewSectionPage extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  NewSectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('New Section'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter your section details',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.pop(_controller.text);
              },
              child: Text('Add Section'),
            ),
          ],
        ),
      ),
    );
  }
}