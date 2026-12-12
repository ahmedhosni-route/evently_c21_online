import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/services/event_service.dart';
import 'package:flutter/material.dart';

class EditEventProvider extends ChangeNotifier {
  final EventModel event;
  final EventService _service = EventService();

  late TextEditingController titleController;
  late TextEditingController descController;
  late AppCategory selectedCategory;
  late int tabIndex;
  late DateTime selectedDate;
  TimeOfDay? selectedTime;
  bool isLoading = false;

  EditEventProvider(this.event) {
    titleController = TextEditingController(text: event.title);
    descController = TextEditingController(text: event.desc);
    tabIndex = categories.indexWhere((c) => c.id == event.categoryId);
    if (tabIndex < 0) tabIndex = 0;
    selectedCategory = categories[tabIndex];
    selectedDate = DateTime.tryParse(event.date) ?? DateTime.now();
    selectedTime = _parseTime(event.time);
  }

  TimeOfDay? _parseTime(String text) {
    try {
      final match = RegExp(r'(\d{1,2}):(\d{2})\s*(AM|PM|ص|م)?',
          caseSensitive: false)
          .firstMatch(text);
      if (match == null) return null;
      int hour = int.parse(match.group(1)!);
      final minute = int.parse(match.group(2)!);
      final period = match.group(3)?.toUpperCase();
      if (period == 'PM' || period == 'م') {
        if (hour < 12) hour += 12;
      } else if (period == 'AM' || period == 'ص') {
        if (hour == 12) hour = 0;
      }
      return TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      return null;
    }
  }

  void changeIndexTap(int index) {
    tabIndex = index;
    selectedCategory = categories[index];
    notifyListeners();
  }

  Future<void> changeDate(BuildContext context) async {
    final now = DateTime.now();
    final first = selectedDate.isBefore(now) ? selectedDate : now;
    final value = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: first,
      lastDate: now.add(const Duration(days: 365 * 2)),
    );
    if (value != null) {
      selectedDate = value;
      notifyListeners();
    }
  }

  Future<void> changeTime(BuildContext context) async {
    final value = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (value != null) {
      selectedTime = value;
      notifyListeners();
    }
  }
  Future<EventModel?> updateEvent(BuildContext context) async {
    if (titleController.text.trim().isEmpty) {
      Toast.show(context: context, title: "Title is required");
      return null;
    }
    isLoading = true;
    notifyListeners();
    try {
      final updated = EventModel(
        id: event.id,
        title: titleController.text.trim(),
        desc: descController.text.trim(),
        categoryId: selectedCategory.id,
        date: selectedDate.toString(),
        time: selectedTime != null
            ? selectedTime!.format(context)
            : event.time,
        usersFav: event.usersFav,
        userId: event.userId,
      );
      await _service.updateEvent(updated);
      isLoading = false;
      notifyListeners();
      return updated;
    } catch (e) {
      if (context.mounted) {
        Toast.show(context: context, title: e.toString());
      }
      isLoading = false;
      notifyListeners();
      return null;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    super.dispose();
  }
}