import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'repository/task_repository.dart';
import 'blocs/task_bloc.dart';
import 'ui/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi repository in-memory
    final taskRepo = TaskRepository();

    return BlocProvider(
      // Mendaftarkan TaskBloc agar tersedia di seluruh widget tree
      create: (_) => TaskBloc(repository: taskRepo),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter BLoC To-Do List',
        theme: ThemeData(
          primarySwatch: Colors.lightBlue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

//not applicable for the "main.dart" configuration
