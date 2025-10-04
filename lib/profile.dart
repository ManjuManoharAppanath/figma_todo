import 'package:flutter/material.dart';

class Profile  extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _profileState();
}

class _profileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return (Scaffold(
    backgroundColor: Colors.grey[200],
    body: Column(
    children: [Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: const BoxDecoration(
    color: Colors.teal,
    borderRadius: BorderRadius.only(
    bottomLeft: Radius.circular(20),
    bottomRight: Radius.circular(20),
    ),
    ),
    child: Column(
    children: const [
    CircleAvatar(
    radius: 40,
    backgroundImage: AssetImage('images/OIP.jpeg'),
    ),
    SizedBox(height: 10),
    Text(
    "Welcome Jeegar goyani",
    style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white),
    ),
    ],
    ),
    ),

    const SizedBox(height: 20),


    Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: const [
    CircleAvatar(
    radius: 50,
    backgroundColor: Colors.white,
    child: Icon(Icons.access_time, size: 40, color: Colors.teal),
    ),
    Text(
    "Good Afternoon",
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
    ],
    ),
SizedBox(height: 10),
       Align(alignment:Alignment.topLeft,child: const Text("task list",)),
    const SizedBox(height: 20),


    Expanded(
    child: Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
    BoxShadow(
    color: Colors.black12,
    blurRadius: 8,
    offset: Offset(0, 4)),
    ],
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

    Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: const [
    Text(
    "Daily Task",
    style: TextStyle(
    fontSize: 16, fontWeight: FontWeight.bold),
    ),
    Icon(Icons.add, color: Colors.teal),
    ],
    ),
    const SizedBox(height: 16),

    Expanded(
    child: ListView(
    children: const [
    TaskItem(
    text: "Learning Programming by 12PM", isDone: true),
    TaskItem(text: "Learn how to cook by 1PM"),
    TaskItem(text: "Learn how to play at 2PM"),
    TaskItem(text: "Have lunch at 4PM"),
    TaskItem(text: "Going to travel 6PM"),
    ],
    ),
    ),
    ],
    ),
    ),
    ),
    ],
    ),)
    );
    }
    }

    class TaskItem extends StatelessWidget {
    final String text;
    final bool isDone;

    const TaskItem({super.key, required this.text, this.isDone = false});

    @override
    Widget build(BuildContext context) {
    return Row(
    children: [
    Checkbox(
    value: isDone,
    onChanged: (val) {},
    activeColor: Colors.teal,
    ),
    Expanded(
    child: Text(
    text,
    style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    decoration: isDone ?
    TextDecoration.lineThrough : null,
    ),

    ),
    ),
    ],
    );
    }
    }

