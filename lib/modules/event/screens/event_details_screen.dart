import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/core/service/toast_app.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/screens/edit_event_screen.dart';
import 'package:evently_c21_online/modules/event/services/event_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class EventDetailsScreen extends StatefulWidget {
  final EventModel event;
  const EventDetailsScreen({super.key, required this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late EventModel event;

  @override
  void initState() {
    super.initState();
    event = widget.event;
  }

  Future<void> _edit() async {
    final updated = await Navigator.push<EventModel>(
      context,
      MaterialPageRoute(builder: (_) => EditEventScreen(event: event)),
    );
    if (updated != null) setState(() => event = updated);
  }

  Future<void> _delete() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete event"),
        content: const Text("Are you sure you want to delete this event?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text("Cancel")),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text("Delete",
                  style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (confirm != true) return;
    try {
      await EventService().deleteEvent(event.id);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) Toast.show(context: context, title: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = categories.firstWhere(
          (c) => c.id == event.categoryId,
      orElse: () => categories.first,
    );
    final date = DateTime.tryParse(event.date) ?? DateTime.now();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Event details",
            style: theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp)),
        actions: [
          IconButton(
            onPressed: _edit,
            icon: Icon(Icons.edit_outlined, color: theme.primaryColor),
          ),
          IconButton(
            onPressed: _delete,
            icon: const Icon(Icons.delete_outline, color: Colors.red),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.asset(
                    category.image,
                    height: 193.h,
                    width: 343.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Text(event.title,
                  style: theme.textTheme.titleLarge!
                      .copyWith(fontSize: 16.sp)),
              SizedBox(height: 16.h),
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: theme.primaryColorDark,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: theme.dividerColor),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: theme.scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Icon(Icons.calendar_month,
                          color: theme.primaryColor),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat("dd MMMM").format(date),
                          style: theme.textTheme.titleMedium!
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          event.time,
                          style: theme.textTheme.bodyMedium!
                              .copyWith(fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Text("Description",
                  style: theme.textTheme.titleLarge!
                      .copyWith(fontSize: 16.sp)),
              SizedBox(height: 8.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: theme.primaryColorDark,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: theme.dividerColor),
                ),
                child: Text(
                  event.desc,
                  style: theme.textTheme.bodyMedium!
                      .copyWith(fontSize: 13.sp, height: 1.5),
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}