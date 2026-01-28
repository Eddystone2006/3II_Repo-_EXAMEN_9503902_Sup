import 'package:flutter/material.dart';
import 'student.dart';
import 'student_details.dart';

class StudentList extends StatefulWidget {
  const StudentList({super.key});

  State<StudentList> createState() => _StudentListState();
}

class _StudentListState extends State<StudentList> {
  List<Student> students = [
    Student('9503902', 'Eddy', 'Dawusso', '3II', 12.5),
    Student('9503523', 'Moctar', 'Traore', '3II', 9.0),
    Student('9502347', 'Awa', 'Diop', '3ISR', 15.0),
  ];

  TextEditingController searchController = TextEditingController();
  List<Student> searchResults = [];

  void initState() {
    super.initState();
    searchResults = students;
  }

  void addStudent(Student s) {
    setState(() {
      students.add(s);
      searchResults = students;
    });
  }

  void updateStudent(int index, Student s) {
    setState(() {
      students[index] = s;
      searchResults = students;
    });
  }

  void deleteStudent(int index) {
    setState(() {
      students.removeAt(index);
      searchResults = students;
    });
  }

  double average() {
    if (students.isEmpty) return 0.0;
    double sum = 0;
    for (var s in students) sum += s.note;
    return sum / students.length;
  }

  double best() {
    if (students.isEmpty) return 0.0;
    double m = students.first.note;
    for (var s in students) if (s.note > m) m = s.note;
    return m;
  }

  double worst() {
    if (students.isEmpty) return 0.0;
    double m = students.first.note;
    for (var s in students) if (s.note < m) m = s.note;
    return m;
  }

  int countAdmis() {
    int c = 0;
    for (var s in students) if (s.note > 10) c++;
    return c;
  }

  int countAjourned() {
    int c = 0;
    for (var s in students) if (s.note < 10) c++;
    return c;
  }

  void doSearch() {
    String q = searchController.text.trim().toLowerCase();
    if (q.isEmpty) {
      setState(() => searchResults = students);
      return;
    }
    setState(() {
      searchResults = students
          .where(
            (s) =>
                s.numero.toLowerCase() == q || s.nom.toLowerCase().contains(q),
          )
          .toList();
    });
  }

  Future<void> showAddDialog() {
    final numero = TextEditingController();
    final nom = TextEditingController();
    final prenom = TextEditingController();
    final classe = TextEditingController();
    final note = TextEditingController();

    return showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Ajouter un étudiant'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: numero,
                  decoration: const InputDecoration(label: Text('Numero')),
                ),
                TextField(
                  controller: nom,
                  decoration: const InputDecoration(label: Text('Nom')),
                ),
                TextField(
                  controller: prenom,
                  decoration: const InputDecoration(label: Text('Prenom')),
                ),
                TextField(
                  controller: classe,
                  decoration: const InputDecoration(label: Text('Classe')),
                ),
                TextField(
                  controller: note,
                  decoration: const InputDecoration(label: Text('Note sur 20')),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                if (numero.text.isEmpty ||
                    nom.text.isEmpty ||
                    prenom.text.isEmpty ||
                    classe.text.isEmpty ||
                    note.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Veuillez remplir tout les champ'),
                    ),
                  );
                  return;
                }
                double n =
                    double.tryParse(note.text.replaceAll(',', '.')) ?? 0.0;
                addStudent(
                  Student(numero.text, nom.text, prenom.text, classe.text, n),
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Etudiant ajouté')),
                );
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }

  void showStats() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Statistique de la classe'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Moyenne générale : ${average().toStringAsFixed(2)}'),
              Text('Meilleure note : ${best().toStringAsFixed(2)}'),
              Text('Plus faible note : ${worst().toStringAsFixed(2)}'),
              Text('Admis : ${countAdmis()}'),
              Text('Ajournés : ${countAjourned()}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des etudiants'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: showStats, icon: const Icon(Icons.bar_chart)),
          IconButton(
            onPressed: () {
              setState(() => searchController.text = '');
              doSearch();
            },
            icon: const Icon(Icons.clear),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      hintText: 'Rechercher par numero ou nom',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: doSearch,
                  child: const Text('Rechercher'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: searchResults.length,
              itemBuilder: (context, index) {
                final s = searchResults[index];
                final originalIndex = students.indexOf(s);
                return Card(
                  child: ListTile(
                    title: Text('${s.nom.toUpperCase()} ${s.prenom}'),
                    subtitle: Text(
                      'N°: ${s.numero} - Classe: ${s.classe} - Note: ${s.note}',
                    ),
                    onTap: () async {
                      final res = await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              StudentDetails(student: s, index: originalIndex),
                        ),
                      );
                      if (res != null && res is Map) {
                        if (res['action'] == 'delete') {
                          deleteStudent(originalIndex);
                        } else if (res['action'] == 'update' &&
                            res['student'] is Student) {
                          updateStudent(originalIndex, res['student']);
                        }
                      }
                    },
                    onLongPress: () {
                      showDialog<void>(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text('Supprimer'),
                            content: const Text(
                              'Voulez-vous supprimer cet étudiant ?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Annuler'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  deleteStudent(originalIndex);
                                  Navigator.pop(context);
                                },
                                child: const Text('Supprimer'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
