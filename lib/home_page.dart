import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'student_model.dart';
import 'student_form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DBHelper db = DBHelper();
  List<Student> students = [];

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  Future<void> _loadStudents() async {
    final data = await db.getStudents();
    setState(() {
      students = data;
    });
    print("DEBUG HOME LOAD: ${students.length} siswa"); // debug
  }

  void _addStudent() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentFormPage(
          onSubmit: (s) async {
            await db.insertStudent(s);
          },
        ),
      ),
    );

    if (result == true) {
      _loadStudents(); // refresh setelah balik
    }
  }

  void _editStudent(Student s) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StudentFormPage(
          existing: s,
          onSubmit: (edited) async {
            await db.updateStudent(edited);
          },
        ),
      ),
    );

    if (result == true) {
      _loadStudents();
    }
  }

  void _deleteStudent(int id) async {
    await db.deleteStudent(id);
    _loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Siswa"),
        centerTitle: true,
      ),
      body: students.isEmpty
          ? const Center(child: Text("Belum ada data"))
          : ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, i) {
                final s = students[i];
                return Card(
                  child: ListTile(
                    title: Text(s.namaLengkap),
                    subtitle: Text("NISN: ${s.nisn}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _editStudent(s),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteStudent(s.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addStudent,
        child: const Icon(Icons.add),
      ),
    );
  }
}
