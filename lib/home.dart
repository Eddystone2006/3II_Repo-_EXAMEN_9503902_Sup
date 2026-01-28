import 'package:flutter/material.dart';
import 'student/student_list.dart';
import 'loginPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HOME PAGE"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 9, 255, 140),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Center(
            child: Text(
              "Bienvenue dans l'application de gestion des etudiants",
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const StudentList(),
                      ),
                    );
                  },
                  child: const Text("Liste des etudiants"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: const Text("Deconnnexion"),
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.lightBlue[50],
    );
  }
}
