import 'package:flutter/material.dart';
import '../database/database.dart';

/// Global key to access the database from anywhere.
/// In a real app you'd use Riverpod/Provider; for now we keep it simple.
class DatabaseProvider extends InheritedWidget {
  final AppDatabase database;

  const DatabaseProvider({
    super.key,
    required this.database,
    required super.child,
  });

  static AppDatabase of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<DatabaseProvider>();
    assert(provider != null, 'No DatabaseProvider found in context');
    return provider!.database;
  }

  @override
  bool updateShouldNotify(DatabaseProvider oldWidget) =>
      database != oldWidget.database;
}
