import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'src/app.dart';

Future<String?> _loadSavedToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('auth_token');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final initialToken = await _loadSavedToken();
  runApp(ProviderScope(child: SoftTouchApp(initialToken: initialToken)));
}
