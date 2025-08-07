import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class TimerWidget extends StatefulWidget {
  const TimerWidget({super.key});

  @override
  State<TimerWidget> createState() => _TimerWidget();
}

class _TimerWidget extends State<TimerWidget> {
  late DateTime endTime;
  Duration remainingTime = Duration();
  Timer? countdownTimer;

  @override
  void initState() {
    super.initState();
    _setNewEndTime();
    _startTimer();
  }

  void _setNewEndTime() {
    final now = DateTime.now();

    DateTime baseDrawTime = DateTime(now.year, now.month, now.day, 19, 0);
    while (baseDrawTime.isBefore(now)) {
      baseDrawTime = baseDrawTime.add(const Duration(days: 2));
    }

    endTime = baseDrawTime;
  }

  void _startTimer() {
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final diff = endTime.difference(now);

      if (diff.isNegative) {
        _setNewEndTime();
      }

      setState(() {
        remainingTime = endTime.difference(DateTime.now());
      });
    });
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formattedEndDate = DateFormat('MMMM d, yyyy').format(endTime);

    final days = remainingTime.inDays.toString();
    final hours = remainingTime.inHours
        .remainder(24)
        .toString()
        .padLeft(2, '0');
    final minutes = remainingTime.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    final seconds = remainingTime.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Next Live Draw',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
              ),
              Text(
                formattedEndDate,
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          Container(
            height: 100.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.shade100,
                  spreadRadius: 2,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Image.asset(
                    'assets/green2.jpeg',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 10.h,
                    horizontal: 10.w,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TimeColumn(label: "DAYS", value: days),
                      ),
                      TimeSeparator(),
                      Expanded(
                        child: TimeColumn(label: "HOURS", value: hours),
                      ),
                      TimeSeparator(),
                      Expanded(
                        child: TimeColumn(label: "MINS", value: minutes),
                      ),
                      TimeSeparator(),
                      Expanded(
                        child: TimeColumn(label: "SECS", value: seconds),
                      ),
                    ],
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

class TimeColumn extends StatelessWidget {
  final String label;
  final String value;

  const TimeColumn({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 4.h),
        Container(
          width: 50.w,
          height: 60.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            border: Border.all(
              color: Colors.white.withOpacity(0.6),
              width: 2.5,
            ),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Text(
            value.padLeft(2, '0'),
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class TimeSeparator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Text(
        ":",
        style: TextStyle(
          color: Colors.white,
          fontSize: 25.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
