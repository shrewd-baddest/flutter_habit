import 'package:flutter/material.dart';

List<Map<String, dynamic>> completion = [
  {"rate": "87%", "description": "completion rate", "color": Colors.green},
  {"rate": "5", "description": "New habits", "color": Colors.blue},
  {"rate": "13", "description": "Day streak", "color": Colors.yellow},
  {"rate": "48", "description": "Total Completions", "color": Colors.purple},
  {"rate": "4", "description": "Active habits", "color": Colors.red},
];

List<Map<String, Map<String, bool>>> Activity = [
  {
    "wk1": {
      "mon": true,
      "tue": false,
      "wed": true,
      "thu": true,
      "fri": false,
      "sat": true,
      "sun": false,
    },
  },
  {
    "wk2": {
      "mon": true,
      "tue": true,
      "wed": false,
      "thu": true,
      "fri": true,
      "sat": false,
      "sun": true,
    },
  },
  {
    "wk3": {
      "mon": false,
      "tue": true,
      "wed": true,
      "thu": false,
      "fri": true,
      "sat": true,
      "sun": false,
    },
  },
  {
    "wk4": {
      "mon": true,
      "tue": false,
      "wed": true,
      "thu": true,
      "fri": false,
      "sat": true,
      "sun": true,
    },
  },
];
