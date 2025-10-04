import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  TextEditingController nameController = TextEditingController();
  TextEditingController partnerNameController = TextEditingController();
  String result = "";
  List<Map<String, String>> history = [];

  String calculateFlames(String name1, String name2) {
    List<String> flamesList = ['F', 'L', 'A', 'M', 'E', 'S'];
    Map<String, String> relations = {
      'F': 'Friends',
      'L': 'Love',
      'A': 'Affection',
      'M': 'Marriage',
      'E': 'Enemy',
      'S': 'Siblings',
    };

    name1 = name1.replaceAll(' ', '').toLowerCase();
    name2 = name2.replaceAll(' ', '').toLowerCase();

    List<String> n1 = name1.split('');
    List<String> n2 = name2.split('');

    for (int i = 0; i < n1.length; i++) {
      for (int j = 0; j < n2.length; j++) {
        if (n1[i] == n2[j]) {
          n1[i] = '';
          n2[j] = '';
          break;
        }
      }
    }

    int count = n1.where((c) => c != '').length + n2.where((c) => c != '').length;

    int index = 0;
    while (flamesList.length > 1) {
      index = (index + count - 1) % flamesList.length;
      flamesList.removeAt(index);
    }

    return relations[flamesList.first]!;
  }

  _getResultColor(String result) {
    if (result == "Friends") {
      return Colors.blue;
    } else if (result == "Love") {
      return Colors.pink;
    } else if (result == "Affection") {
      return Colors.purple;
    } else if (result == "Marriage") {
      return Colors.orange;
    } else if (result == "Enemy") {
      return Colors.redAccent;
    } else if (result == "Siblings") {
      return Colors.green;
    }
    return Colors.black;
  }

  _showHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("History"),
          content: SingleChildScrollView(
            child: ListBody(
              children: history.map((entry) {
                return Text("${entry['name1']} & ${entry['name2']} = ${entry['result']}");
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Close"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flames"),
        backgroundColor: Colors.red,
        centerTitle: false,
        leading: Icon(Icons.heat_pump_sharp),
        actions: [
          IconButton(
            icon: Icon(Icons.history),
            tooltip: "Show History",
            onPressed: (){
              setState(() {
                _showHistoryDialog();
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: nameController,

              decoration: InputDecoration(
                hintText: "Enter your name",
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: partnerNameController,
              decoration: InputDecoration(
                hintText: "Enter your partner's name",
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child: MaterialButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onPressed: () {
                setState(() {
                  String name = nameController.text.trim();
                  String partnerName = partnerNameController.text.trim();
                  result = calculateFlames(name, partnerName);
                  if (name.isNotEmpty && partnerName.isNotEmpty) {
                    history.insert(0, {
                      'name1': name,
                      'name2': partnerName,
                      'result': result,
                    });
                  }
                });
              },
              color: Colors.redAccent,
              child: Icon(Icons.find_in_page),
            ),
          ),
          AnimatedContainer(
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child: AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              style: TextStyle(
                color: _getResultColor(result),
                fontSize: result.isNotEmpty ? 50 : 30,
                fontWeight: FontWeight.bold,
              ),
              child: Text(
                result,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
       