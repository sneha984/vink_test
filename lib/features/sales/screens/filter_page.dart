import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/commons/global_variables/global_variables.dart';
import '../../../theme/palette.dart';

class FilterPage extends StatefulWidget {
  final List<String> customers;

  const FilterPage({super.key, required this.customers});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String selectedRange = "This Month";
  String selectedStatus = "Pending";
  String selectedCustomer = "All Customers";

  DateTime? fromDate;
  DateTime? toDate;

  late List<String> customerList;

  final ranges = ["All Dates", "Today", "This Week", "This Month", "Custom"];
  final statusList = ["Pending", "Invoiced", "Cancelled"];

  @override
  void initState() {
    super.initState();
    customerList = ["All Customers", ...widget.customers];
  }

  bool get showDates =>
      selectedRange == "This Week" ||
      selectedRange == "This Month" ||
      selectedRange == "Custom";

  void onRangeChange(String value) {
    final now = DateTime.now();

    setState(() {
      selectedRange = value;
      fromDate = null;
      toDate = null;

      if (value == "Today") {
        fromDate = DateTime(now.year, now.month, now.day);
        toDate = fromDate;
      }
    });
  }

  Future<void> pickDate(bool isFrom) async {
    final now = DateTime.now();

    DateTime firstDate = DateTime(2020);
    DateTime lastDate = DateTime(2100);
    DateTime initialDate = now;

    if (selectedRange == "This Week") {
      final start = now.subtract(Duration(days: now.weekday - 1));
      firstDate = DateTime(start.year, start.month, start.day);
      lastDate = firstDate.add(const Duration(days: 6));
      initialDate = firstDate;
    } else if (selectedRange == "This Month") {
      firstDate = DateTime(now.year, now.month, 1);
      lastDate = DateTime(now.year, now.month + 1, 0);
      initialDate = firstDate;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Palette.primaryBlue,
              surface: Palette.cardBg,
              onSurface: Palette.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isFrom) {
          fromDate = picked;
        } else {
          toDate = picked;
        }
      });
    }
  }

  String formatDate(DateTime? date) {
    if (date == null) return "";
    return "${date.day}/${date.month}/${date.year}";
  }

  void applyFilter() {
    Navigator.pop(context, {
      "range": selectedRange,
      "fromDate": fromDate,
      "toDate": toDate,
      "status": selectedStatus,
      "customer": selectedCustomer,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.black,
      appBar: AppBar(
        backgroundColor: Palette.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Palette.white,
            size: width * 0.055,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Filters",
          style: GoogleFonts.urbanist(
            color: Palette.white,
            fontSize: width * 0.05,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context, "reset"),
            icon: Icon(
              Icons.visibility_outlined,
              color: Palette.primaryBlue,
              size: width * 0.05,
            ),
          ),
          GestureDetector(
            onTap: applyFilter,
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(right: width * 0.04),
                child: Text(
                  "Filter",
                  style: GoogleFonts.urbanist(
                    color: Palette.primaryBlue,
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(width * 0.04),
        child: Column(
          children: [
            const Divider(color: Palette.white12),
            SizedBox(height: height * 0.025),
            Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              decoration: BoxDecoration(
                color: Palette.searchBg,
                borderRadius: BorderRadius.circular(width * 0.08),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedRange,
                  dropdownColor: Palette.searchBg,
                  icon: Icon(
                    Icons.keyboard_arrow_down,
                    color: Palette.white,
                    size: width * 0.05,
                  ),
                  style: GoogleFonts.urbanist(
                    color: Palette.white,
                    fontSize: width * 0.04,
                  ),
                  items: ranges
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            style: GoogleFonts.urbanist(
                              color: Palette.white,
                              fontSize: width * 0.04,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => onRangeChange(v!),
                ),
              ),
            ),
            SizedBox(height: height * 0.025),
            if (showDates)
              Row(
                children: [
                  Expanded(
                    child: _dateBox(
                      context,
                      text: fromDate == null
                          ? "From Date"
                          : formatDate(fromDate),
                      onTap: () => pickDate(true),
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: _dateBox(
                      context,
                      text: toDate == null ? "To Date" : formatDate(toDate),
                      onTap: () => pickDate(false),
                    ),
                  ),
                ],
              ),
            SizedBox(height: height * 0.025),
            Row(
              children: statusList.map((e) {
                final selected = selectedStatus == e;

                Color bgColor = Palette.searchBg;

                if (selected) {
                  bgColor = Palette.primaryBlue;
                }

                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => selectedStatus = e),
                    child: Container(
                      margin: EdgeInsets.only(right: width * 0.02),
                      height: height * 0.055,
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(width * 0.03),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        e,
                        style: GoogleFonts.urbanist(
                          color: Palette.white,
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: height * 0.025),
            Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              decoration: BoxDecoration(
                color: Palette.searchBg,
                borderRadius: BorderRadius.circular(width * 0.03),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCustomer,
                  isExpanded: true,
                  dropdownColor: Palette.searchBg,
                  icon: Icon(
                    Icons.keyboard_arrow_down,
                    color: Palette.white54,
                    size: width * 0.05,
                  ),
                  style: GoogleFonts.urbanist(
                    color: Palette.white,
                    fontSize: width * 0.04,
                  ),
                  items: customerList
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            style: GoogleFonts.urbanist(
                              color: Palette.white,
                              fontSize: width * 0.04,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    setState(() => selectedCustomer = v!);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dateBox(
    BuildContext context, {
    required String text,
    required VoidCallback onTap,
  }) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: h * 0.06,
        padding: EdgeInsets.symmetric(horizontal: w * 0.03),
        decoration: BoxDecoration(
          color: Palette.searchBg,
          borderRadius: BorderRadius.circular(w * 0.03),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today,
              color: Palette.primaryBlue,
              size: w * 0.045,
            ),
            SizedBox(width: w * 0.02),
            Text(
              text,
              style: GoogleFonts.urbanist(
                color: Palette.white,
                fontSize: w * 0.038,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
