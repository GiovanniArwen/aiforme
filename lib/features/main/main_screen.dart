import 'package:aiforme/features/chatpot/presentation/chatpot.dart';
import 'package:aiforme/features/grammarcheck/presentation/grammar.dart';
import 'package:aiforme/features/imageRecognizer/presentation/imagereco.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  int currentindex = 0;
  List<Widget> screens = [chatpot(), Imagerecoginze(), GrammarScreen()];
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFF0D0D0D),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D0D0D), Color(0xFF1A1A2E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: screens[currentindex],
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(20),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: currentindex,
          onTap: (index) {
            setState(() {
              currentindex = index;
            });
          },

          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,

          type: BottomNavigationBarType.fixed,

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              activeIcon: Icon(Icons.chat_bubble),
              label: "Chat",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.image_outlined),
              activeIcon: Icon(Icons.image),
              label: "Vision",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.spellcheck_outlined),
              activeIcon: Icon(Icons.spellcheck),
              label: "Grammar",
            ),
          ],
        ),
      ),
    );
  }
}
