import 'package:evently_c21_online/core/constent/app_category.dart';
import 'package:evently_c21_online/modules/event/models/event_model.dart';
import 'package:evently_c21_online/modules/event/provider/edit_event_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatelessWidget {
  final EventModel event;
  const EditEventScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ChangeNotifierProvider(
      create: (_) => EditEventProvider(event),
      child: Consumer<EditEventProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text("Edit event",
                  style: theme.textTheme.titleLarge!
                      .copyWith(fontSize: 16.sp)),
            ),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16.r),
                                child: Image.asset(
                                  provider.selectedCategory.image,
                                  height: 193.h,
                                  width: 343.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(height: 8.h),
                            DefaultTabController(
                              length: categories.length,
                              initialIndex: provider.tabIndex,
                              child: TabBar(
                                isScrollable: true,
                                tabAlignment: TabAlignment.start,
                                dividerColor: Colors.transparent,
                                indicatorColor: Colors.transparent,
                                labelPadding: const EdgeInsets.all(4),
                                onTap: provider.changeIndexTap,
                                tabs: List.generate(categories.length, (i) {
                                  final e = categories[i];
                                  final selected = provider.tabIndex == i;
                                  return Tab(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16.w, vertical: 8.h),
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? theme.primaryColor
                                            : theme.primaryColorDark,
                                        borderRadius:
                                        BorderRadius.circular(16.r),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(e.icon,
                                              color: selected
                                                  ? Colors.white
                                                  : theme.primaryColor),
                                          const SizedBox(width: 8),
                                          Text(
                                            e.name,
                                            style: TextStyle(
                                                color: selected
                                                    ? Colors.white
                                                    : theme.primaryColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Text("Title",
                                style: theme.textTheme.titleLarge!
                                    .copyWith(fontSize: 16.sp)),
                            SizedBox(height: 8.h),
                            TextFormField(
                              controller: provider.titleController,
                              decoration:
                              const InputDecoration(hintText: "Event title"),
                            ),
                            SizedBox(height: 16.h),
                            Text("Description",
                                style: theme.textTheme.titleLarge!
                                    .copyWith(fontSize: 16.sp)),
                            SizedBox(height: 8.h),
                            SizedBox(
                              height: 168.h,
                              child: TextFormField(
                                controller: provider.descController,
                                minLines: null,
                                maxLines: null,
                                expands: true,
                                textAlignVertical: TextAlignVertical.top,
                                decoration: const InputDecoration(
                                    hintText: "Event Description"),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            _InfoRow(
                              icon: Icons.date_range,
                              label: "Event Date",
                              value: DateFormat("MMM dd, yyyy")
                                  .format(provider.selectedDate),
                              onTap: () => provider.changeDate(context),
                            ),
                            SizedBox(height: 12.h),
                            _InfoRow(
                              icon: Icons.access_time,
                              label: "Event Time",
                              value: provider.selectedTime != null
                                  ? provider.selectedTime!.format(context)
                                  : provider.event.time,
                              onTap: () => provider.changeTime(context),
                            ),
                            SizedBox(height: 16.h),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: provider.isLoading
                            ? null
                            : () async {
                          final updated =
                          await provider.updateEvent(context);
                          if (updated != null && context.mounted) {
                            Navigator.pop(context, updated);
                          }
                        },
                        child: provider.isLoading
                            ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                            : const Text("Update event"),
                      ),
                    ),
                    SizedBox(height: 12.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, color: theme.primaryColor),
        SizedBox(width: 8.w),
        Text(label,
            style: theme.textTheme.titleLarge!.copyWith(fontSize: 16.sp)),
        const Spacer(),
        InkWell(
          onTap: onTap,
          child: Text(
            value,
            style: theme.textTheme.titleMedium!.copyWith(
              fontSize: 14.sp,
              decoration: TextDecoration.underline,
              decorationColor: theme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}