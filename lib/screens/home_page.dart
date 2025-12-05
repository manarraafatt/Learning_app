import 'package:flutter/material.dart';
import 'package:learning_app/components/bottom_bar.dart';
import 'package:learning_app/components/topics.dart';
import 'package:learning_app/screens/colors_page.dart';
import 'package:learning_app/screens/family_page.dart';
import 'package:learning_app/screens/numbers_page.dart';
import 'package:learning_app/screens/phrases_page.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 254, 254),

      body: CustomScrollView(
        physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverAppBar(
            pinned: false,   
            floating: true, 
            backgroundColor: Color.fromARGB(255, 255, 254, 254),
            elevation: 0,
            title: Text(
              "Hi, welcome back!",
              style: TextStyle(
                fontSize: 32,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  child: Container(
                    height: 10,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0XFFF1EDE8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: 0.3,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0XFF8EB9DF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Text(
                    "Choose a topic\n  to start learning!",
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Topics(
                      title: "Numbers",
                      color: Color(0XFF8EB9DF),
                      icon: Icons.onetwothree,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => NumbersPage()),);
                      },
                    ),
                    SizedBox(width: 40),
                    Topics(
                      title: "Family Members",
                      color: Color(0XFFC3BBDE),
                      icon: Icons.family_restroom,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => FamilyPage()),);
                      },
                    ),
                  ],
                ),

                SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Topics(
                      title: "Colors",
                      color: Color(0XFFF8D374),
                      icon: Icons.color_lens,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ColorsPage()),);
                      },
                    ),
                    SizedBox(width: 40),
                    Topics(
                      title: "Phrases",
                      color: Color(0XFFAAD28F),
                      icon: Icons.message,
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => PhrasesPage()),);
                      },
                    ),
                  ],
                ),

                SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomBar(currentIndex: 0),
    );
  }
}
