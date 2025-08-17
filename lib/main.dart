import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/empty_home_page.dart';
import 'pages/note_detail_page.dart';

void main() => runApp(const NotesApp());

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HSI Notes',
      theme: buildAppTheme(Brightness.light),
      routes: {
        '/': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
        '/empty': (_) => const EmptyHomePage(),
        '/note': (_) => const NoteDetailPage(),
      },
    );
  }
}
