import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../config/theme/app_theme.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  final List<Map<String, dynamic>> topPlayers = [
    {
      'rank': 1,
      'name': 'Ahmed Hassan',
      'xp': 8500,
      'level': 'English Master',
      'emoji': '👑',
    },
    {
      'rank': 2,
      'name': 'Fatima Ali',
      'xp': 7800,
      'level': 'Fluent Warrior',
      'emoji': '🥈',
    },
    {
      'rank': 3,
      'name': 'Mohammed Sara',
      'xp': 7200,
      'level': 'Fluent Warrior',
      'emoji': '🥉',
    },
    {
      'rank': 4,
      'name': 'You',
      'xp': 5800,
      'level': 'Speaker',
      'emoji': '💎',
      'isYou': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFF8F9FA),
              const Color(0xFFEFF4FB),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  "Leaderboard 🏆",
                  style: GoogleFonts.poppins(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3436),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "Top English learners worldwide",
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    color: const Color(0xFF636E72),
                  ),
                ),
                SizedBox(height: 24.h),

                // Top 3 Podium
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _PodiumCard(
                      rank: 2,
                      name: topPlayers[1]['name'],
                      xp: topPlayers[1]['xp'],
                      height: 120.h,
                      emoji: '🥈',
                    ),
                    _PodiumCard(
                      rank: 1,
                      name: topPlayers[0]['name'],
                      xp: topPlayers[0]['xp'],
                      height: 150.h,
                      emoji: '👑',
                    ),
                    _PodiumCard(
                      rank: 3,
                      name: topPlayers[2]['name'],
                      xp: topPlayers[2]['xp'],
                      height: 100.h,
                      emoji: '🥉',
                    ),
                  ],
                ),
                SizedBox(height: 30.h),

                // Other Players
                Column(
                  children: List.generate(
                    topPlayers.length - 3,
                    (index) {
                      final player = topPlayers[index + 3];
                      return _LeaderboardRow(
                        rank: player['rank'],
                        name: player['name'],
                        level: player['level'],
                        xp: player['xp'],
                        isYou: player['isYou'] ?? false,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PodiumCard extends StatelessWidget {
  final int rank;
  final String name;
  final int xp;
  final double height;
  final String emoji;

  const _PodiumCard({
    required this.rank,
    required this.name,
    required this.xp,
    required this.height,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: _getGradient(),
            boxShadow: [
              BoxShadow(
                color: _getColor().withOpacity(0.3),
                blurRadius: 15,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Center(
            child: Text(
              emoji,
              style: TextStyle(fontSize: 28.sp),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: height,
          child: Container(
            decoration: BoxDecoration(
              gradient: _getGradient(),
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: _getColor().withOpacity(0.2),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '#$rank',
                  style: GoogleFonts.poppins(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '$xp XP',
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          width: 80.w,
          child: Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2D3436),
            ),
          ),
        ),
      ],
    );
  }

  LinearGradient _getGradient() {
    if (rank == 1) {
      return LinearGradient(
        colors: [const Color(0xFFFFD93D), const Color(0xFFFDCB6E)],
      );
    } else if (rank == 2) {
      return LinearGradient(
        colors: [const Color(0xFFBDC3C7), const Color(0xFF95A5A6)],
      );
    } else {
      return LinearGradient(
        colors: [const Color(0xFFE8A87C), const Color(0xFFD4845C)],
      );
    }
  }

  Color _getColor() {
    if (rank == 1) {
      return const Color(0xFFFFD93D);
    } else if (rank == 2) {
      return const Color(0xFFBDC3C7);
    } else {
      return const Color(0xFFE8A87C);
    }
  }
}

class _LeaderboardRow extends StatelessWidget {
  final int rank;
  final String name;
  final String level;
  final int xp;
  final bool isYou;

  const _LeaderboardRow({
    required this.rank,
    required this.name,
    required this.level,
    required this.xp,
    required this.isYou,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isYou ? AppTheme.primaryColor.withOpacity(0.1) : Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isYou
              ? AppTheme.primaryColor.withOpacity(0.3)
              : const Color(0xFFDFE6E9),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppTheme.purpleGradient,
            ),
            child: Center(
              child: Text(
                '#$rank',
                style: GoogleFonts.poppins(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2D3436),
                      ),
                    ),
                    if (isYou)
                      Padding(
                        padding: EdgeInsets.only(left: 8.w),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            'You',
                            style: GoogleFonts.poppins(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  level,
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    color: const Color(0xFF636E72),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD93D).withOpacity(0.2),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              '$xp XP',
              style: GoogleFonts.poppins(
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFFFD93D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}