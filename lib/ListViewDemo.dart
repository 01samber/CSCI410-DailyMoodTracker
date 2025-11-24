import 'package:flutter/material.dart';

class ListViewDemo extends StatefulWidget {
  const ListViewDemo({super.key});

  @override
  State<ListViewDemo> createState() => _ListViewDemoState();
}

class _ListViewDemoState extends State<ListViewDemo> {
  List<Map<String, String>> entries = [];

  final TextEditingController _noteController = TextEditingController();
  String selectedMood = '😊';

  final List<String> moods = ['😊', '😢', '😡', '😍', '😴', '😎'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daily Mood Tracker'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final item = entries[index];
          Color bgColor;
          switch (item['mood']) {
            case '😊':
              bgColor = Colors.green[200]!;
              break;
            case '😢':
              bgColor = Colors.blue[200]!;
              break;
            case '😡':
              bgColor = Colors.red[200]!;
              break;
            case '😍':
              bgColor = Colors.pink[200]!;
              break;
            case '😴':
              bgColor = Colors.grey[300]!;
              break;
            case '😎':
              bgColor = Colors.orange[200]!;
              break;
            default:
              bgColor = Colors.white;
          }

          return Column(
            children: [
              SizedBox(height: 8),
              Card(
                color: bgColor,
                elevation: 3,
                child: ListTile(
                  leading: Text(item['mood']!, style: TextStyle(fontSize: 24)),
                  title: Text(item['note'] ?? ''),
                  subtitle: Text(item['date'] ?? ''),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          _noteController.clear();
          selectedMood = '😊';
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Add Mood Entry'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButton<String>(
                    value: selectedMood,
                    items: moods
                        .map(
                          (m) => DropdownMenuItem(
                            value: m,
                            child: Text(m, style: TextStyle(fontSize: 24)),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedMood = val!;
                      });
                    },
                  ),
                  TextField(
                    controller: _noteController,
                    decoration: InputDecoration(labelText: 'Note'),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final now = DateTime.now();
                    setState(() {
                      entries.add({
                        'date':
                            '${now.day}/${now.month}/${now.year} ${now.hour}:${now.minute}',
                        'mood': selectedMood,
                        'note': _noteController.text,
                      });
                    });
                    Navigator.pop(context);
                  },
                  child: Text('Add'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
