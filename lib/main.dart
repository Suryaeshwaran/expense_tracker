import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'database/app_database.dart';
import 'screens/home_screen.dart';
import 'services/reminder_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ReminderService.instance.init();
  await ReminderService.instance.rescheduleFromSaved();

  final database = AppDatabase();
  runApp(
    Provider<AppDatabase>.value(
      value: database,
      child: const ExpenseTrackerApp(),
    ),
  );
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeScreen(),
    );
  }
}