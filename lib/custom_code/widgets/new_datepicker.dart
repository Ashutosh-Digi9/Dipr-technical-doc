// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';

class NewDatepicker extends StatefulWidget {
  const NewDatepicker({
    super.key,
    this.width,
    this.height,
    this.date,
  });

  final double? width;
  final double? height;
  final DateTime? date;

  @override
  State<NewDatepicker> createState() => _NewDatepickerState();
}

class _NewDatepickerState extends State<NewDatepicker> {
  DateRangePickerController _datePickerController = DateRangePickerController();
  PickerDateRange? selectedDateRange; // To store the selected range
  String _selectedDateRangeText = '';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SfDateRangePicker(
            controller: _datePickerController,
            selectionMode: DateRangePickerSelectionMode.range,
            onSelectionChanged: _onSelectionChanged,
            view: DateRangePickerView.month,
            showTodayButton: true,
            enablePastDates: false,
            monthViewSettings: DateRangePickerMonthViewSettings(
              showTrailingAndLeadingDates: true,
            ),
            headerStyle: DateRangePickerHeaderStyle(
              backgroundColor: Colors.blue,
              textAlign: TextAlign.center,
              textStyle: TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            selectionTextStyle: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            rangeTextStyle: TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Selected Range: $_selectedDateRangeText',
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _saveDateRange,
            child: Text('Save Date Range'),
          ),
        ],
      ),
    );
  }

  void _onSelectionChanged(DateRangePickerSelectionChangedArgs args) {
    if (args.value is PickerDateRange) {
      setState(() {
        selectedDateRange = args.value;
        final startDate = selectedDateRange?.startDate;
        final endDate = selectedDateRange?.endDate ?? startDate;
        _selectedDateRangeText =
            '${startDate?.day}/${startDate?.month}/${startDate?.year} - ${endDate?.day}/${endDate?.month}/${endDate?.year}';
      });
    }
  }

  void _saveDateRange() {
    if (selectedDateRange != null) {
      // Get the start date from the selected range
      DateTime startDate = selectedDateRange!.startDate!;

      // Validate that the start date is not before the provided widget.date
      if (widget.date != null && startDate.isBefore(widget.date!)) {
        // Show a validation error message if the start date is before widget.date
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Start date cannot be before ${DateFormat('yyyy/MM/dd').format(widget.date!)}')),
        );
        return;
      }

      // If valid, add the selected start and end date to the app state list
      List<DateTime> allDates = [];
      DateTime endDate =
          selectedDateRange!.endDate ?? selectedDateRange!.startDate!;
      for (int i = 0; i <= endDate.difference(startDate).inDays; i++) {
        allDates.add(startDate.add(Duration(days: i)));
      }

      // Update the app state (FFAppState is assumed to be FlutterFlow's app state management)
      FFAppState().update(() {
        FFAppState().listofdate.addAll(allDates);
      });

      // Show a success message or perform any additional actions

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Date range saved!')),
      );
      Navigator.of(context).pop();
    } else {
      // Show an error message if no date is selected
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a date range')),
      );
    }
  }
}
