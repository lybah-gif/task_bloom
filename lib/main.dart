import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/auth_gate.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/todo_list_screen.dart';
import 'screens/add_task_screen.dart';
import 'utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const TaskBloomApp());
}

class TaskBloomApp extends StatelessWidget {
  const TaskBloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskBloom',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      /// 🔐 Auth-based routing
      routes: {
        '/': (_) => const AuthGate(),        // decides login or home
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const TodoListScreen(),
        '/add': (_) => const AddTaskScreen(),
      },
    );
  }
}
