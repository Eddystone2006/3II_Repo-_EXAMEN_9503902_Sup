import 'package:flutter/material.dart';
import 'student.dart';

class StudentDetails extends StatefulWidget {
  const StudentDetails({super.key, required this.student, required this.index});
  final Student student;
  final int index;

  State<StudentDetails> createState() => _StudentDetailsState();
}

class _StudentDetailsState extends State<StudentDetails> {
  late TextEditingController numero;
  late TextEditingController nom;
  late TextEditingController prenom;
  late TextEditingController classe;
  late TextEditingController note;

  void initState() {
    super.initState();
    numero = TextEditingController(text: widget.student.numero);
    nom = TextEditingController(text: widget.student.nom);
    prenom = TextEditingController(text: widget.student.prenom);
    classe = TextEditingController(text: widget.student.classe);
    note = TextEditingController(text: widget.student.note.toString());
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.student.nom} ${widget.student.prenom}'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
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
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    double n =
                        double.tryParse(note.text.replaceAll(',', '.')) ?? 0.0;
                    final s = Student(
                      numero.text,
                      nom.text,
                      prenom.text,
                      classe.text,
                      n,
                    );
                    Navigator.pop(context, {'action': 'update', 'student': s});
                  },
                  child: const Text('Modifier'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, {'action': 'delete'});
                  },
                  child: const Text('Supprimer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
