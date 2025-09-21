import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sy_task/constants/widgets/custom_container.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    return DefaultTabController(
      length: 3, // number of tabs
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: height * 0.1,
          automaticallyImplyLeading: false,
          title: const SearchBar(
            elevation: WidgetStatePropertyAll(0),
            hintText: 'Start your search',
            leading: Icon(Icons.search),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.work_outline), text: "Experience"),
              Tab(icon: Icon(Icons.design_services_outlined), text: "Service"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            homeContent(height: height),
            experienceContent(height: height),
            serviceContent(height: height),
          ],
        ),
      ),
    );
  }
}

Widget homeContent({required double height}) {
  return SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.white,
            elevation: 2,
            child: customContainer(
              bRadius: 18,
              vMargin: 13,
              hMargin: 12,
              borderColor: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Continue searching for hairstylists in London",
                    ),
                  ),
                  customContainer(
                    bRadius: 12,
                    height: 70,
                    width: 70,
                    containerColor: Colors.deepPurple.shade400,
                  ),
                ],
              ),
            ),
          ),

          Text(
            'Recently viewed homes  >',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(
            height: height * 0.2,
            child: ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return commomPropertyView(
                  color: Color.fromARGB(255, (117 + index * 5), 181, (233)),
                  height: 110,
                  width: 150,
                  location: 'London,UK',
                  data: '1 bed',
                );
              },
            ),
          ),
          Text(
            'Stay near Wembley Stadium  >',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(
            height: height * 0.4,
            child: ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return commomPropertyView(
                  color: Colors.cyan.shade400,
                  height: 150,
                  width: 210,
                  location: 'London,UK',
                  data: '1 bed',
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

Widget experienceContent({required double height}) {
  return SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.white,
            elevation: 2,
            child: customContainer(
              bRadius: 18,
              vMargin: 13,
              hMargin: 12,
              borderColor: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Continue searching for hairstylists in London",
                    ),
                  ),
                  customContainer(
                    bRadius: 12,
                    height: 70,
                    width: 70,
                    containerColor: Colors.yellowAccent.shade400,
                  ),
                ],
              ),
            ),
          ),

          Text(
            'Recently viewed experiences  >',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(
            height: height * 0.2,
            child: ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return commomPropertyView(
                  color: Colors.deepOrange.shade200,
                  height: 110,
                  width: 150,
                  location: 'London sightseeing',
                  data: '5 hours ',
                );
              },
            ),
          ),
          Text(
            'SY Originals  >',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(
            height: height * 0.4,
            child: ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return commomPropertyView(
                  color: Colors.pink.shade300,
                  height: 150,
                  width: 210,
                  location: 'Learn to play tennis',
                  data: '1 bed',
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

Widget serviceContent({required double height}) {
  return SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.white,
            elevation: 2,
            child: customContainer(
              bRadius: 18,
              vMargin: 13,
              hMargin: 12,
              borderColor: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Continue searching for hairstylists in London",
                    ),
                  ),
                  customContainer(
                    bRadius: 12,
                    height: 70,
                    width: 70,
                    containerColor: Colors.brown.shade400,
                  ),
                ],
              ),
            ),
          ),

          Text(
            'Services in London  >',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(
            height: height * 0.2,
            child: ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return commomPropertyView(
                  color: Colors.indigo.shade300,
                  height: 110,
                  width: 150,
                  location: 'Photography',
                  data: '277 Available',
                );
              },
            ),
          ),
          Text(
            'Photography  >',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          SizedBox(
            height: height * 0.4,
            child: ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return commomPropertyView(
                  color: Colors.green.shade300,
                  height: 150,
                  width: 210,
                  location: 'London private Photoshoot',
                  data: '1 bed',
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

Widget commomPropertyView({
  required Color color,
  required double height,
  required double width,
  required String location,
  required String data,
}) {
  return Container(
    margin: EdgeInsets.only(right: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            customContainer(
              bRadius: 12,
              containerColor: color,
              width: width,
              height: height,
            ),
            Positioned(
              top: 2,
              right: 2,
              child: Icon(CupertinoIcons.heart_solid, color: Colors.grey),
            ),
          ],
        ),
        Text(
          location,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            wordSpacing: 1.3,
            letterSpacing: 1.3,
          ),
        ),
        Text(data, style: TextStyle(fontSize: 10)),
      ],
    ),
  );
}

