import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class ResultWidget extends StatelessWidget {
  const ResultWidget({super.key});

  String getCurrentDate() {
    return DateFormat('MMMM d, y').format(DateTime.now());
  }

  List<String> generateDailyNumbers({int count = 7}) {
    final now = DateTime.now();
    final seed = int.parse(DateFormat('yyyyMMdd').format(now));
    final random = Random(seed);
    final Set<int> numbers = {};

    while (numbers.length < count) {
      numbers.add(random.nextInt(99) + 1);
    }

    return numbers.map((e) => e.toString().padLeft(2, '0')).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> dailyNumbers = generateDailyNumbers();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: EdgeInsets.all(12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Latest Draw Results',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
          ),
          SizedBox(height: 12),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color.fromARGB(255, 0, 177, 21),
                  Color.fromARGB(255, 1, 158, 31),
                ],
              ),
              borderRadius: BorderRadius.circular(16.r),
            ),
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                Text(
                  getCurrentDate(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8.w,
                  children: List.generate(
                    dailyNumbers.length,
                    (index) => NumberBall(
                      number: dailyNumbers[index],
                      highlight: index == 0 || index == 4 || index == 5,
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade700,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    'Raffle ID : DW3SDSGC',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NumberBall extends StatelessWidget {
  final String number;
  final bool highlight;

  const NumberBall({super.key, required this.number, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 16.r,
      backgroundColor: highlight ? Colors.white : Colors.green.shade100,
      child: Text(
        number,
        style: TextStyle(
          color: highlight ? Colors.blue.shade900 : Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 14.sp,
        ),
      ),
    );
  }
}
