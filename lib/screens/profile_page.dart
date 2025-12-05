import 'package:flutter/material.dart';
import 'package:learning_app/components/bottom_bar.dart';
import 'package:learning_app/models/profile_items.dart';
import 'package:learning_app/screens/login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFEFF5F9),
      appBar: AppBar(
        title: Text(
          "LearnEasy",
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
        backgroundColor: Color.fromARGB(255, 200, 227, 246),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CircleAvatar(
                  radius: 70,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 68,
                    backgroundImage: AssetImage("images/profile/avatar.jpg"),
                  ),
                ),
              ),
              Text("Manar Raafat", style: TextStyle(fontSize: 18)),
              Text("manarraafatt@gmail.com", style: TextStyle(fontSize: 18)),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      ProfileItems(
                        icon: Icons.person_2_outlined,
                        text: "About me",
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        indent: 25,
                        endIndent: 25,
                        color: Colors.grey[300],
                      ),
                      ProfileItems(icon: Icons.insights, text: "My Skills"),
                        Divider(
                        height: 1,
                        thickness: 1,
                        indent: 25,
                        endIndent: 25,
                        color: Colors.grey[300],
                      ),
                      ProfileItems(icon: Icons.menu_book, text: "My Courses"),
                        Divider(
                        height: 1,
                        thickness: 1,
                        indent: 25,
                        endIndent: 25,
                        color: Colors.grey[300],
                      ),
                      ProfileItems(icon: Icons.settings, text: "Settings"),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15,),
              ElevatedButton(onPressed: (){
                Navigator.pushReplacement(context, 
                MaterialPageRoute(builder: (context) => LoginPage()),);
              }, 
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF6C63FF),
                foregroundColor: Colors.white
              ),
              child: Text("Logout"),
              ),
              SizedBox(height: 15,),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomBar(currentIndex: 1),
    );
  }
}
