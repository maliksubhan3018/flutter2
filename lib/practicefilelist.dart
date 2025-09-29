import 'package:flutter/material.dart';

class Listpractice extends StatefulWidget {
  const Listpractice({super.key});

  @override
  State<Listpractice> createState() => _ListpracticeState();
}

class _ListpracticeState extends State<Listpractice> {
  final List<String> mylist = [
    "cold drink",
    "fries",
    "pepsi",
    "pizza",
    "burger",
    "sandwich",
    "pasta",
    "coffee",
    "water",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // ✅ AppBar
        appBar: AppBar(
          title: const Text("MyClassList", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.black,
        ),

        // ✅ Drawer
        drawer: Drawer(
          child: ListView(
            children: const [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text("My Drawer", style: TextStyle(color: Colors.white)),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Home"),
              ),
            ],
          ),
        ),

        // ✅ Floating Button (AlertDialog directly here)
        floatingActionButton: FloatingActionButton(
          elevation: 8,
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Hello!"),
                content: const Text("This is an Alert Dialog."),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text("Close"),
                  ),
                ],
              ),
            );
          },
          child: const Icon(Icons.add),
        ),

        // ✅ Bottom Navigation Bar
        bottomNavigationBar: BottomAppBar(
          color: Colors.lightBlueAccent,
          shape: const CircularNotchedRectangle(),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.home)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.menu)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.dashboard)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            ],
          ),
        ),

        // ✅ Body
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: mylist.length,
                  itemBuilder: (context, index) {
                    return foodcard(mylist[index]);
                  },
                ),
              ),
              // ✅ Bottom button for BottomSheet directly here
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                child: ElevatedButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => Container(
                        height: 150,
                        color: Colors.grey[200],
                        child: const Center(
                          child: Text(
                            "This is a Bottom Sheet",
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    );
                  },
                  child: const Text("Open Bottom Sheet"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ✅ Food Card Widget
Widget foodcard(String items) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 3),
    padding: const EdgeInsets.symmetric(horizontal: 2),
    height: 40,
    decoration: BoxDecoration(
      color: Colors.teal,
      border: Border.all(color: Colors.black),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: Text(
        items,
        style: const TextStyle(color: Colors.black, fontSize: 16),
      ),
    ),
  );
}
