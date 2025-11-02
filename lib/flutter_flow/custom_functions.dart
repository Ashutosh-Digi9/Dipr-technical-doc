import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

String advNumber() {
  // write a function to generate a unique number which has "WCD" following current date
  String currentDate = DateFormat('yyyyMMdd').format(DateTime.now());
  int randomNum = math.Random().nextInt(10000);
  return 'ADVT$currentDate$randomNum';
}

String rONumber() {
  // write a function to generate a unique number which has "WCD" following current date
  String currentDate = DateFormat('yyyyMMdd').format(DateTime.now());
  int randomNum = math.Random().nextInt(10000);
  return 'RO$currentDate$randomNum';
}

int stringtoint(String value) {
  // write a function to convert a string into integer
  return int.parse(value);
}

double subtractBudget(
  double total,
  double raised,
) {
  // write a function to subtract
  return total - raised;
}

List<DocumentReference>? returnfirsttwousers(
  List<DocumentReference>? waitinglistusers,
  int numberofvendors,
) {
  if (waitinglistusers == null || waitinglistusers.isEmpty) {
    return waitinglistusers;
  } else {
    return waitinglistusers.take(numberofvendors).toList();
  }
}

bool? returntrueforlessthen1hourdifference(DateTime times) {
  // function to check whetehr the passed time is less than 7pm of the indian time
  final indianTime =
      DateTime.now().toUtc().add(Duration(hours: 5, minutes: 30));
  final indian7pm =
      DateTime(indianTime.year, indianTime.month, indianTime.day, 19, 0, 0);
  return times.isBefore(indian7pm);
}

double stringtodouble(String value) {
  // write a function to convert a string into integer
  return double.parse(value);
}

List<DocumentReference>? remove1andadd1atendCopy(
    List<DocumentReference>? waitinglist) {
  // Check if the list is not null and has at least two elements
  if (waitinglist != null && waitinglist.length >= 2) {
    // Remove the first two elements and store them in variables
    var firstElement = waitinglist.removeAt(0);
    // Note: After removing the first, the second becomes the first

    // Add the removed elements to the end of the list
    waitinglist..add(firstElement);
  }

  // Return the modified list
  return waitinglist;
}

double addAmount(List<ListofapprovedStruct> invoice) {
  double value = 0.0;

  for (var items in invoice) {
    double? parsedValue = items.amount;
    if (parsedValue != null) {
      value = value + parsedValue;
    }
  }
  return value;
}

List<DocumentReference>? returnfulllisremoving2(
    List<DocumentReference>? waitinglist) {
  if (waitinglist == null || waitinglist.isEmpty) {
    return waitinglist;
  } else {
    return waitinglist.skip(2).toList();
  }
}

List<DocumentReference>? remove2andadd2atend(
  List<DocumentReference>? waitingList,
  int numberOfVendors,
) {
  // Check if the list is not null and has at least two elements
  if (waitingList != null && waitingList.length >= numberOfVendors) {
    // Create a temporary list to store the removed elements
    List<DocumentReference> removedElements = [];

    // Remove the first 'numberOfVendors' elements and store them
    for (int i = 0; i < numberOfVendors; i++) {
      removedElements.add(waitingList.removeAt(0));
    }

    // Add the removed elements to the end of the list
    waitingList.addAll(removedElements);
  }

  // Return the modified list
  return waitingList;
}

List<DocumentReference>? removeandappend(
  List<DocumentReference>? waitinglist,
  List<DocumentReference>? listofusersallocated,
) {
  if (waitinglist != null && listofusersallocated != null) {
    // Create a new list to store removed elements
    List<DocumentReference> removedElements = [];

    // Remove elements in listofusersallocated from waitinglist and add to removedElements
    listofusersallocated.forEach((user) {
      if (waitinglist.remove(user)) {
        removedElements.add(user);
      }
    });

    // Add the removed elements to the end of the list
    waitinglist.addAll(removedElements);
  }

  // Return the modified list
  return waitinglist;
}

String rOnumberNEW(int ronumber) {
  String formattedNumber = ronumber.toString().padLeft(6, '0');
  // Generate the release order number
  String releaseOrderNumber = 'DIPR/ARN/$formattedNumber';
  return releaseOrderNumber;
}

DateTime formatdate(DateTime date) {
  final formatter = DateFormat.yMMMd();
  final formattedString = formatter.format(date);
  final formattedDateTime = formatter.parse(formattedString);
  return formattedDateTime;
}

int index(int indexinList) {
  return indexinList + 1;
}

DateTime return7pmdatetime(DateTime currnttime) {
  DateTime sevenPM =
      DateTime(currnttime.year, currnttime.month, currnttime.day, 19, 0);
  return sevenPM;
}

double? totalinvoiceamoutcalculate(List<double> values) {
  double total = 0.0;
  for (double value in values) {
    total += value;
  }
  return total;
}

String listOfintosinglestring(List<String> listOFstring) {
  // write a function convert a lsit of string into single string data sepearted by comma
  return listOFstring.join(',');
}

String convertToString(int releaseNumber) {
  return releaseNumber.toString();
}

double addamount(
  double budgetamount,
  double newamount,
) {
  return budgetamount + newamount;
}

List<DateTime> listOfDates(
  DateTime? startDate,
  DateTime? enddate,
) {
  // return a list of dates from start date to end date
  List<DateTime> datesList = [];
  if (startDate != null && enddate != null) {
    DateTime date = startDate;
    while (date.isBefore(enddate) || date.isAtSameMomentAs(enddate)) {
      datesList.add(date);
      date = date.add(Duration(days: 1));
    }
  }
  return datesList;
}

String? ampountintowords(String? amount) {
  if (amount == null || amount.isEmpty) {
    return null;
  }

  try {
    int number = int.parse(amount);
    if (number == 0) {
      return "zero";
    }

    List<String> units = [
      "",
      "one",
      "two",
      "three",
      "four",
      "five",
      "six",
      "seven",
      "eight",
      "nine"
    ];
    List<String> teens = [
      "ten",
      "eleven",
      "twelve",
      "thirteen",
      "fourteen",
      "fifteen",
      "sixteen",
      "seventeen",
      "eighteen",
      "nineteen"
    ];
    List<String> tens = [
      "",
      "",
      "twenty",
      "thirty",
      "forty",
      "fifty",
      "sixty",
      "seventy",
      "eighty",
      "ninety"
    ];
    List<String> thousands = ["", "thousand", "lakh", "crore"];

    String convertLessThanThousand(int number) {
      if (number == 0) {
        return "";
      } else if (number < 10) {
        return units[number];
      } else if (number < 20) {
        return teens[number - 10];
      } else {
        return tens[number ~/ 10] +
            (number % 10 != 0 ? " " + units[number % 10] : "");
      }
    }

    String convert(int number) {
      if (number == 0) {
        return "";
      }

      String result = "";
      int i = 0;
      List<int> parts = [];

      while (number > 0) {
        parts.add(number % 1000);
        number ~/= 1000;
        i++;
      }

      i = parts.length - 1;

      while (i >= 0) {
        if (parts[i] != 0) {
          String temp = convertLessThanThousand(parts[i]);
          if (i == 1) {
            result += temp + " " + thousands[i] + " ";
          } else if (i == 2) {
            result += temp + " " + thousands[i] + " ";
          } else if (i == 3) {
            result += temp + " " + thousands[i] + " ";
          } else {
            result += temp + " ";
          }
        }
        i--;
      }

      return result.trim();
    }

    String convertIndian(int number) {
      if (number == 0) {
        return "zero";
      }

      List<String> resultParts = [];
      int crore = number ~/ 10000000;
      number %= 10000000;
      int lakh = number ~/ 100000;
      number %= 100000;
      int thousand = number ~/ 1000;
      number %= 1000;
      int hundred = number ~/ 100;
      number %= 100;

      if (crore > 0) {
        resultParts.add(convertLessThanThousand(crore) + " crore");
      }
      if (lakh > 0) {
        resultParts.add(convertLessThanThousand(lakh) + " lakh");
      }
      if (thousand > 0) {
        resultParts.add(convertLessThanThousand(thousand) + " thousand");
      }
      if (hundred > 0) {
        resultParts.add(convertLessThanThousand(hundred) + " hundred");
      }
      if (number > 0) {
        resultParts.add(convertLessThanThousand(number));
      }

      return resultParts.join(" ").trim();
    }

    return convertIndian(int.parse(amount)).trim();
  } catch (e) {
    print("Error converting amount to words: $e");
    return null;
  }
}
