import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/services/event_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EventProvider extends ChangeNotifier {
  EventService eventService = EventService();
  int tabIndex = 0;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  AppCategory selectedCategory = categories.first;
  bool isLoading = false;

  void changeIndexTap(int index) {
    tabIndex = index;
    selectedCategory = categories[index];
    notifyListeners();
  }

  void changeDate(BuildContext context) {
    showDatePicker(
            context: context,
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(Duration(days: 365)))
        .then(
      (value) {
        selectedDate = value;
        notifyListeners();
      },
    );
  }

  void changeTime(BuildContext context) {
    showTimePicker(context: context, initialTime: TimeOfDay.now()).then(
      (value) {
        selectedTime = value;
        notifyListeners();
      },
    );
  }

  Future<void> addEvent(BuildContext context) async {
    isLoading = true;
    notifyListeners();
    try {
      await eventService.addEvent(EventModel(
          title: titleController.text,
          date: selectedDate.toString(),
          categoryId: selectedCategory.id,
          desc: descController.text,
          time: selectedTime!.format(context)));
      isLoading = false;
      notifyListeners();
      Navigator.pop(context);
    } catch (e) {
      Toast.show(context: context, title: e.toString());
      isLoading = false;
      notifyListeners();
    }
  }
}
