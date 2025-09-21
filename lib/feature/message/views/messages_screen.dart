import 'package:flutter/material.dart';
import 'package:sy_task/constants/widgets/custom_container.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> tabsName = [
    {"name": "All", "index": 0},
    {"name": "Travelling", "index": 1},
    {"name": "Support", "index": 2},
  ];

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Messages',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tabs
            SizedBox(
              height: height * 0.05,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: tabsName.length,
                itemBuilder: (context, index) {
                  return _tabs(
                    isSelected: selectedIndex == tabsName[index]["index"],
                    tabName: tabsName[index]['name'],
                    onTap: () {
                      setState(() {
                        selectedIndex = tabsName[index]["index"];
                      });
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            _tabContent(selectedIndex),
            if (selectedIndex == 0) _messageStructure(),
            if (selectedIndex == 0) _messageStructure(),
          ],
        ),
      ),
    );
  }

  Widget _tabContent(int index) {
    switch (index) {
      case 0:
        return Container();
      case 1:
        return const Center(child: Text("Travelling Messages"));
      case 2:
        return const Center(child: Text("Support Messages"));
      default:
        return const Center(child: Text("No Messages"));
    }
  }
}

Widget _tabs({
  required String tabName,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 5.0),
    child: customContainer(
      bRadius: 20,
      vPadding: 12,
      hPadding: 20,
      onTap: onTap,
      containerColor: isSelected ? Colors.black87 : Colors.black12,
      child: Text(
        tabName,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: isSelected ? Colors.white : Colors.black87,
        ),
      ),
    ),
  );
}

Widget _messageStructure() {
  return ListTile(
    leading: CircleAvatar(
      backgroundColor: const Color.fromARGB(221, 16, 16, 16),
      radius: 30,
      child: Text('A', style: TextStyle(fontSize: 30, color: Colors.white)),
    ),
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'SY Support',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Text(
          'Yesterday',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w200),
        ),
      ],
    ),
    subtitle: Text(
      'Lorem Ipsum is a dummy text commonly used in the printing and typesetting industry. It has been the industry.',
      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
    ),
  );
}
