import 'package:flutter/material.dart';
import 'package:myapp/pages/acceuil.dart';
import 'package:myapp/pages/profil.dart';
import 'package:myapp/pages/task.dart';
import 'package:myapp/theme/colors.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _getTitle() {
    switch (_selectIndex) {
      case 0:
        return 'Accueil';
      case 1:
        return 'Profil';
      default:
        return '';
    }
  }

  int _selectIndex = 0;

  final List<Widget> _pages = [Acceuil(), Profil(), Task()];
  
  void _onItemTapped(int index) {
    setState(() {
      _selectIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _getTitle(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
            Icon(Icons.notifications, color: AppColors.primaryColor, size: 30),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profil'),
        ],
        selectedItemColor: AppColors.primaryColor,
      ),
      body: IndexedStack(index: _selectIndex, children: _pages),
    );
  }
}
