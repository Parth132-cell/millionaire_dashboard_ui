import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrizeBreakdown extends StatelessWidget {
  const PrizeBreakdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),

      padding: EdgeInsets.all(10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Prize Breakdown",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
          ),
          SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildPrizeCard(
                  title: 'WIN THE',
                  title2: 'GRAND PRIZE',
                  description:
                      'win the biggest grand prize when you match all seven random numbers in any order',
                  amount: '66 Million',
                  currency: 'AED',
                  gradient: const LinearGradient(
                    colors: [
                      Color.fromARGB(255, 0, 177, 21),
                      Color.fromARGB(255, 1, 158, 31),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                _buildPrizeCard(
                  title: 'WIN WEEKLY',
                  title2: 'RAFFLE DRAW',
                  description:
                      'win the biggest grand prize when you match all seven random numbers in any order',
                  amount: '100,000',
                  currency: 'AED',
                  gradient: const LinearGradient(
                    colors: [Color(0xFF33A934), Color(0xFF239F2D)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrizeCard({
    required String title,
    required String title2,
    required String description,

    required String amount,
    required String currency,
    required Gradient gradient,
  }) {
    return Container(
      width: 300,
      padding: EdgeInsets.all(10.w),
      margin: EdgeInsets.only(right: 12.w),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            title2,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: Colors.yellow,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            description,
            style: TextStyle(fontSize: 10.sp, color: Colors.white70),
          ),
          SizedBox(height: 2.h),
          Text(
            currency,
            style: TextStyle(fontSize: 12.sp, color: Colors.white),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
