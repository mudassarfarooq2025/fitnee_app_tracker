import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/activity.dart';

class ActivityProvider extends ChangeNotifier {
  List<Activity> _activities = [];
  List<Activity> get activities => _activities;

  Future<void> loadActivities() async {
    _activities = await DBHelper.instance.getAll();
    notifyListeners();
  }

  Future<void> add(Activity a) async {
    await DBHelper.instance.insert(a);
    await loadActivities();
  }

  int totalStepsOn(DateTime date) {
    return _activities
        .where((a) =>
    a.date.year == date.year &&
        a.date.month == date.month &&
        a.date.day == date.day)
        .fold(0, (sum, a) => sum + a.steps);
  }
}
