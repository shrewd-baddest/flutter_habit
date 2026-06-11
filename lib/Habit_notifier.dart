import 'dart:convert';
import 'dart:ui';

import 'package:blog_app/habit_madel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;

class HabitNotifier extends AsyncNotifier<HabitModel?> {
  @override
  Future<HabitModel?> build() async {
    return null;
  }

  Future<void> createHabit(HabitModel habit) async {
    state = const AsyncLoading();

    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:5000/api/habits'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(habit.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        state = AsyncData(habit);
      } else {
        throw Exception('Failed to create habit: ${response.body}');
      }
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

Future<List<HabitModel>> getHabits() async {
  try {
    final res = await http.get(Uri.parse('http://10.0.2.2:5000/api/getHabits'));

    if (res.statusCode != 200) {
      throw Exception('Failed to fetch habits');
    }
    var resData = jsonDecode(res.body);

    final List<dynamic> data = resData["habit"];
    print(data);
    return data.map((habit) => HabitModel.fromJson(habit)).toList();
  } catch (e) {
    throw Exception(e);
  }
}

class GetHabitNotifier extends AsyncNotifier<List<HabitModel>> {
  @override
  Future<List<HabitModel>> build() async {
    return getHabits();
  }

  Future<void> refreshProducts() async {
    state = AsyncLoading();
    try {
      final habit = await getHabits();
      state = AsyncData(habit);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

final getHabitProvider =
    AsyncNotifierProvider<GetHabitNotifier, List<HabitModel>>(
      GetHabitNotifier.new,
    );

final habitProvider = AsyncNotifierProvider<HabitNotifier, HabitModel?>(
  HabitNotifier.new,
);

final selectedColorProvider = StateProvider<Color>((ref) => Colors.deepPurple);
