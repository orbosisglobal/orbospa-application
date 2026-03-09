import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/widgets/text.dart';

class FilterSheet extends StatefulWidget {
  const FilterSheet({Key? key}) : super(key: key);

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  double _minPrice = 0;
  double _maxPrice = 5000;

  DateTime? startDate;
  DateTime? endDate;
  TimeOfDay? startTime;
  TimeOfDay? endTime;

  // Date pickers
  Future<void> _pickStartDate() async {
    final DateTime now = DateTime.now();

    final DateTime? date = await showDatePicker(
      context: Navigator.of(context, rootNavigator: true).context,
      initialDate: startDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );

    if (!mounted) return;

    if (date != null) {
      setState(() {
        startDate = date;
      });
    }
  }



  Future<void> _pickEndDate() async {
    if (startDate == null) return;

    final DateTime onlyAllowedEndDate =
    startDate!.add(const Duration(days: 1));

    final DateTime? date = await showDatePicker(
      context: Navigator.of(context, rootNavigator: true).context,
      initialDate: onlyAllowedEndDate,
      firstDate: onlyAllowedEndDate, // 🔒 locked
      lastDate: onlyAllowedEndDate,  // 🔒 locked
    );

    if (!mounted) return;

    if (date != null) {
      setState(() => endDate = date);
    }
  }



  // Time pickers
  Future<void> _pickStartTime() async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: startTime ?? TimeOfDay.now(),
    );
    if (time != null) setState(() => startTime = time);
  }

  Future<void> _pickEndTime() async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: endTime ?? TimeOfDay.now(),
    );
    if (time != null) setState(() => endTime = time);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Filter Spa Services',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            const SizedBox(height: 20),
            const Text('Price Range'),
            RangeSlider(
              values: RangeValues(_minPrice, _maxPrice),
              min: 0,
              max: 5000,
              divisions: 50,
              labels: RangeLabels(
                  '₹${_minPrice.toInt()}', '₹${_maxPrice.toInt()}'),
              onChanged: (values) {
                setState(() {
                  _minPrice = values.start;
                  _maxPrice = values.end;
                });
              },
            ),

            Text('Selected: ₹${_minPrice.toInt()} - ₹${_maxPrice.toInt()}'),

            const SizedBox(height: 25),
            const Text('Select Date Range',
                style: TextStyle(fontWeight: FontWeight.w600)),

            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.calendar_today),
                    label: Text(startDate == null
                        ? 'Start Date'
                        : DateFormat('EEE, d MMM yyyy').format(startDate!)),
                    onPressed: _pickStartDate,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.calendar_today),
                    label: Text(endDate == null
                        ? 'End Date'
                        : DateFormat('EEE, d MMM yyyy').format(endDate!)),
                    onPressed: _pickEndDate,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text('Select Time Range',
                style: TextStyle(fontWeight: FontWeight.w600)),

            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.access_time),
                    label: Text(startTime == null
                        ? 'Start Time'
                        : startTime!.format(context)),
                    onPressed: _pickStartTime,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.access_time),
                    label: Text(endTime == null
                        ? 'End Time'
                        : endTime!.format(context)),
                    onPressed: _pickEndTime,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple.shade400,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pop(context, {
                    'minPrice': _minPrice,
                    'maxPrice': _maxPrice,
                    'startDate': startDate,
                    'endDate': endDate,
                    'startTime': startTime,
                    'endTime': endTime,
                  });
                },
                child:  TextWidget(text: 'Apply Filter',fontsize: bodyMedium,fontWeight: bold,color: priBg,),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
