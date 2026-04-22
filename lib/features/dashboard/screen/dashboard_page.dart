import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vink_test/core/commons/constants/image_constants.dart';
import 'package:vink_test/features/sales/screens/sales_page.dart';

import '../../../core/commons/global_variables/global_variables.dart';
import '../../../core/commons/snackbars/page_transition.dart';
import '../../../theme/palette.dart';

class CabZingDashboard extends StatefulWidget {
  const CabZingDashboard({super.key});

  @override
  State<CabZingDashboard> createState() => _CabZingDashboardState();
}

class _CabZingDashboardState extends State<CabZingDashboard> {
  int selectedDateIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.025),
              _buildHeader(),
              SizedBox(height: height * 0.036),
              _buildRevenueCard(),
              SizedBox(height: height * 0.025),
              _buildStatCard(
                title: "Bookings",
                value: "123",
                subTitle: "Reserved",
                icon: Icons.access_time,
                iconBg: const Color(0xFFF7F2F2),
              ),
              SizedBox(height: height * 0.02),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    SlidePageRoute(page: SalesListPage()),
                  );
                },
                child: _buildStatCard(
                  title: "Invoices",
                  value: "10,232.00",
                  subTitle: "Rupees",
                  icon: Icons.receipt_long,
                  iconBg: const Color(0xFFB9D7D9),
                ),
              ),
              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(ImageConstants.logo, width: width * 0.35),
        CircleAvatar(
          radius: width * 0.045,
          backgroundImage: const NetworkImage(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRffynsRFNN4y-DlyuMLHMQl2ji-UvXKfwwGQ&s',
          ),
        ),
      ],
    );
  }

  Widget _buildRevenueCard() {
    return Container(
      padding: EdgeInsets.all(width * 0.05),
      decoration: BoxDecoration(
        color: Palette.darkCard,
        borderRadius: BorderRadius.circular(width * 0.07),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRevenueHeader(),
          SizedBox(height: height * 0.015),
          _buildGraph(),
          SizedBox(height: height * 0.01),
          Center(
            child: Text(
              "September 2023",
              style: GoogleFonts.urbanist(
                color: Palette.white38,
                fontSize: width * 0.032,
              ),
            ),
          ),
          SizedBox(height: height * 0.025),
          _buildDateSelector(),
        ],
      ),
    );
  }

  Widget _buildGraph() {
    return SizedBox(
      height: height * 0.23,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) =>
                const FlLine(color: Palette.white10, strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: width * 0.08,
                getTitlesWidget: (value, meta) => Text(
                  '${value.toInt()}K',
                  style: GoogleFonts.urbanist(
                    color: Palette.white38,
                    fontSize: width * 0.025,
                  ),
                ),
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: _getSpotsForDate(selectedDateIndex),
              isCurved: true,
              color: Palette.graphLine,
              barWidth: width * 0.007,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    Palette.graphFill.withOpacity(0.4),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return FittedBox(
      child: Row(
        children: List.generate(8, (index) {
          final days = ["01", "02", "03", "04", "05", "06", "07", "08"];
          bool isSelected = index == selectedDateIndex;

          return GestureDetector(
            onTap: () => setState(() => selectedDateIndex = index),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: width * 0.01),
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.03,
                vertical: height * 0.01,
              ),
              decoration: BoxDecoration(
                color: isSelected ? Palette.selectedDate : Colors.transparent,
                borderRadius: BorderRadius.circular(width * 0.025),
              ),
              child: Text(
                days[index],
                style: GoogleFonts.urbanist(
                  color: isSelected ? Palette.white : Palette.white38,
                  fontWeight: FontWeight.bold,
                  fontSize: width * 0.032,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildRevenueHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "SAR ",
                    style: GoogleFonts.urbanist(
                      color: Palette.white38,
                      fontSize: width * 0.035,
                    ),
                  ),
                  TextSpan(
                    text: "2,78,000.00",
                    style: GoogleFonts.urbanist(
                      color: Palette.white,
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.005),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "+21% ",
                    style: GoogleFonts.urbanist(
                      color: Palette.success,
                      fontSize: width * 0.03,
                    ),
                  ),
                  TextSpan(
                    text: "than last month",
                    style: GoogleFonts.urbanist(
                      color: Palette.grey,
                      fontSize: width * 0.03,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Text(
          "Revenue",
          style: GoogleFonts.urbanist(
            color: Palette.white,
            fontSize: width * 0.04,
          ),
        ),
      ],
    );
  }

  List<FlSpot> _getSpotsForDate(int index) {
    return [
      FlSpot(0, 0.5 + (index * 0.1)),
      FlSpot(1, 2.5 + (index * 0.05)),
      FlSpot(2, 2.1),
      FlSpot(3, 3.9),
      FlSpot(4, 2.8),
      FlSpot(5, 3.3),
      FlSpot(6, 2.2),
      FlSpot(7, 2.8),
    ];
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subTitle,
    required IconData icon,
    required Color iconBg,
  }) {
    return Container(
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        color: Palette.cardBg,
        borderRadius: BorderRadius.circular(width * 0.06),
      ),
      child: Row(
        children: [
          Container(
            width: width * 0.09,
            height: height * 0.08,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(width * 0.06),
            ),
            child: Icon(icon, color: Colors.black54, size: width * 0.05),
          ),
          SizedBox(width: width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.urbanist(
                    color: Palette.white70,
                    fontSize: width * 0.035,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.urbanist(
                    color: Palette.white,
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subTitle,
                  style: GoogleFonts.urbanist(
                    color: Palette.white38,
                    fontSize: width * 0.03,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward, color: Palette.white, size: width * 0.05),
        ],
      ),
    );
  }
}
