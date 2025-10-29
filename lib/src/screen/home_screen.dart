// import 'package:flutter/material.dart';
// import 'package:flutter_task1/src/screen/chat_screen.dart';
// import 'package:flutter_task1/src/screen/profile_screen.dart';
// import 'package:flutter_task1/src/screen/tasks_screen.dart';
// import 'package:google_fonts/google_fonts.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int _index = 0;
//   final _pages = const [TasksScreen(), ChatScreen(), ProfileScreen()];

//   @override
//   Widget build(BuildContext context) {
//     final currentRoute = ModalRoute.of(context)?.settings.name ?? '';

//     final hideBottomNav = currentRoute.contains('add') || currentRoute.contains('edit');

//     return Scaffold(
//       extendBody: true,
//       body: AnimatedSwitcher(
//         duration: const Duration(milliseconds: 400),
//         transitionBuilder: (child, animation) {
//           return FadeTransition(opacity: animation, child: child);
//         },
//         child: _pages[_index],
//       ),

//       bottomNavigationBar: hideBottomNav ? null : _buildBottomNavBar(),
//     );
//   }

//   Widget _buildBottomNavBar() {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(25),
//         gradient: const LinearGradient(
//           colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black26,
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(25),
//         child: BottomNavigationBar(
//           currentIndex: _index,
//           onTap: (i) => setState(() => _index = i),
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           type: BottomNavigationBarType.fixed,
//           selectedItemColor: Colors.white,
//           unselectedItemColor: Colors.white70,
//           selectedLabelStyle: GoogleFonts.poppins(
//             fontWeight: FontWeight.w600,
//             fontSize: 13,
//           ),
//           unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
//           items: const [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home_rounded, size: 26),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.chat_bubble_rounded, size: 24),
//               label: 'Chat',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.person_rounded, size: 25),
//               label: 'Profile',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_task1/src/screen/tasks_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(bool) onToggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      TasksScreen(),
      ChatScreen(),
      ProfileScreen(
        isDarkMode: widget.isDarkMode,
        onToggleTheme: widget.onToggleTheme,
      ),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar:_buildBottomNavBar()
  );}  
     

      
  Widget _buildBottomNavBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (i) => setState(() => _selectedIndex = i),
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          selectedLabelStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
          unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded, size: 26),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_rounded, size: 24),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded, size: 25),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
    

}
