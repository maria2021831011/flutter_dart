import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:first_flutter_project/quiz_app/screens/home_screen.dart';
import 'package:first_flutter_project/quiz_app/screens/activity_screen.dart';
import 'package:first_flutter_project/quiz_app/screens/profile_screen.dart';
import 'package:first_flutter_project/quiz_app/screens/search_screen.dart';import 'package:first_flutter_project/quiz_app/provider/navigator_provider.dart';
class NavigationScreen extends StatelessWidget {
  NavigationScreen({super.key});

  // চারটি Screen একটি List-এর মধ্যে রাখা হয়েছে
  // currentIndex অনুযায়ী নির্দিষ্ট Screen দেখানো হবে
  final List<Widget> pages = [
    HomeScreen(),
    SearchScreen(),
    ActivityScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    // Provider থেকে NavigationProvider-এর data নেওয়া হচ্ছে
    // watch() state observe করে, state change হলে widget rebuild হয়
    final navProvider = context.watch<NavigationProvider>();

    return Scaffold(

      // Provider-এর currentIndex অনুযায়ী Screen show করবে
      body: pages[navProvider.currentIndex],

      // নিচের Navigation Menu
      bottomNavigationBar: BottomNavigationBar(

        // Selected item এর color
        selectedItemColor: Colors.blue,

        // Unselected item এর color
        unselectedItemColor: Colors.grey,

        // সব item সমান width পাবে
        type: BottomNavigationBarType.fixed,

        // বর্তমানে কোন item selected আছে
        currentIndex: navProvider.currentIndex,

        // User tab এ click করলে
        onTap: (index) {

          // নতুন index Provider-এ set করা হচ্ছে
          context.read<NavigationProvider>().setIndex(index);
        },

        items: [

          // Home Tab
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          // Search Tab
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search),
            label: "Search",
          ),

          // Activity Tab
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: "Activity",
          ),

          // Profile Tab
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}