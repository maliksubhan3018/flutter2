import 'package:flutter/material.dart';

class Mylistview extends StatefulWidget {
  const Mylistview({super.key});

  @override
  State<Mylistview> createState() => _MylistviewState();
}

class _MylistviewState extends State<Mylistview> {
  List<String> mylist = [
    "cold drink",
    "fries",
    "pepsi",
    "pizza",
    "burger",
    "sandwich",
    "sandwich",
    "sandwich",
    "sandwich",
    "sandwich",
    "sandwich",
    //"pepsi",
    //"pepsi",
    //"pepsi",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
      appBar: AppBar (
       title: Text("MyClassList",style: TextStyle(color: Colors.white),),
          centerTitle: true,
          backgroundColor: Colors.black,
      
      ) ,
         
      
      
      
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
            ],
            
          ),
        ),
        
        bottomNavigationBar: BottomAppBar(
          color: Colors.lightBlueAccent,
          shape: CircularNotchedRectangle(), 
          child: Row(mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: (){}, icon: Icon(Icons.menu)), 
            IconButton(onPressed: (){}, icon: Icon(Icons.menu)),
             IconButton(onPressed: (){}, icon: Icon(Icons.dashboard)),
              IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          ],
            
          ),
        ),
      ),
    );
  }
}

Widget foodcard(String items) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 3),
    padding: EdgeInsets.symmetric(horizontal: 2),
    height: 30,
    width: 80,
    decoration: BoxDecoration(
      color: Colors.teal,
      border: Border.all(color: Colors.black),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: Text(items, style: TextStyle(color: Colors.black)),
    ),
  );
}

Widget foodcardlist() {
  return TextButton(onPressed: () {}, child: Text("rftg"));
}