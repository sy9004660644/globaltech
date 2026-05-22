import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../features/airtime.dart';
import '../features/service.dart';
import '../features/abt.dart';
import '../features/survey.dart';
import 'login.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  Widget buildCard(
      BuildContext context,
      String title,
      IconData icon,
      Widget screen,
      ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xff6A11CB), Color(0xff2575FC)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 5),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F4F8),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff6A11CB),

        /// ✅ UPDATED TITLE (WHITE + BOLD)
        title: const Text(
          "GlobalTech Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () => logout(context),
            icon: const Icon(Icons.logout, color: Colors.white),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome 👋",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 5),

            /// ✅ UPDATED SUBTEXT (BLACK + BOLD)
            const Text(
              "Select a module to continue",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  buildCard(
                    context,
                    "Airtime",
                    Icons.network_cell,
                    const AirtimeScreen(),
                  ),
                  buildCard(
                    context,
                    "Repair",
                    Icons.build,
                    const ServiceScreen(),
                  ),
                  buildCard(
                    context,
                    "APT",
                    Icons.analytics,
                    const AbtScreen(),
                  ),
                  buildCard(
                    context,
                    "Survey",
                    Icons.assignment,
                    const SurveyScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}