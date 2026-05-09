import 'dart:ui';
import 'package:assignment_8/screens/homeScreen.dart';
import 'package:assignment_8/screens/messegaScreen.dart';
import 'package:assignment_8/screens/reelScreen.dart';
import 'package:flutter/material.dart';

class BottomNavigation extends StatefulWidget {
  final int initialIndex;
  const BottomNavigation({super.key, this.initialIndex = 0});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  final screens = [
    HomeScreen(),
    Reelscreen(),
    Messegascreen(),
    Reelscreen(),
    HomeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          IndexedStack(children: screens, index: currentIndex),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(0),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                  child: Container(
                    height: 60,
                    width: MediaQuery.of(context).size.width * 0.90,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          width: 1,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                      color: Colors.white,
                    ),
                    child: BottomNavigationBar(
                      type: BottomNavigationBarType.fixed,
                      backgroundColor: Colors.white,
                      selectedItemColor: Colors.black,
                      onTap: (index) {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      currentIndex: currentIndex,
                      items: const [
                        BottomNavigationBarItem(
                          icon: Icon(Icons.home),
                          label: "",
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(Icons.video_library_outlined),
                          label: "",
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(Icons.send_outlined),
                          label: "",
                        ),

                        BottomNavigationBarItem(
                          icon: Icon(Icons.search),
                          label: "",
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(Icons.account_circle_outlined),
                          label: "",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
