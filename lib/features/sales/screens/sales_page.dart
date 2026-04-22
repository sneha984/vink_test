import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vink_test/core/commons/constants/image_constants.dart';
import 'package:vink_test/features/sales/screens/filter_page.dart';

import '../../../core/commons/global_variables/global_variables.dart';
import '../../../theme/palette.dart';
import '../controller/sales_controller.dart';

class SalesListPage extends ConsumerWidget {
  const SalesListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salesState = ref.watch(salesControllerProvider);

    return Scaffold(
      backgroundColor: Palette.black,
      appBar: AppBar(
        backgroundColor: Palette.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Palette.white,
            size: width * 0.06,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Invoices",
          style: GoogleFonts.urbanist(
            color: Palette.white,
            fontSize: width * 0.045,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Column(
        children: [
          Divider(color: Palette.white12, thickness: 1),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.04,
              vertical: height * 0.015,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: height * 0.06,
                    decoration: BoxDecoration(
                      color: Palette.searchBg,
                      borderRadius: BorderRadius.circular(width * 0.025),
                    ),
                    child: TextField(
                      style: GoogleFonts.urbanist(
                        color: Palette.white,
                        fontSize: width * 0.035,
                      ),
                      cursorColor: Palette.white,
                      onChanged: (value) {
                        ref
                            .read(salesControllerProvider.notifier)
                            .search(value);
                      },
                      decoration: InputDecoration(
                        hintText: "Search",
                        hintStyle: GoogleFonts.urbanist(
                          color: Palette.white38,
                          fontSize: width * 0.035,
                        ),
                        prefixIcon: Image.asset(ImageConstants.search),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: height * 0.015,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: width * 0.03),
                GestureDetector(
                  onTap: () async {
                    salesState.whenData((sales) async {
                      final customers = ref
                          .read(salesControllerProvider.notifier)
                          .allSales
                          .map((e) => e.customerName)
                          .toSet()
                          .toList();

                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FilterPage(customers: customers),
                        ),
                      );

                      if (result == "reset") {
                        ref
                            .read(salesControllerProvider.notifier)
                            .resetFilters();
                      } else if (result != null) {
                        ref
                            .read(salesControllerProvider.notifier)
                            .applyFilter(result);
                      }
                    });
                  },

                  child: Container(
                    height: height * 0.06,
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                    decoration: BoxDecoration(
                      color: Palette.filterBg,
                      borderRadius: BorderRadius.circular(width * 0.025),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.filter_list,
                          color: Palette.accentBlue,
                          size: width * 0.05,
                        ),
                        SizedBox(width: width * 0.02),
                        Text(
                          "Add Filters",
                          style: GoogleFonts.urbanist(
                            color: Palette.white70,
                            fontSize: width * 0.032,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(color: Palette.white12, thickness: 1),
          Expanded(
            child: salesState.when(
              data: (sales) {
                if (sales.isEmpty) {
                  return Center(
                    child: Text(
                      "No Data Found",
                      style: GoogleFonts.urbanist(
                        color: Palette.white38,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: EdgeInsets.only(top: height * 0.01),
                  itemCount: sales.length,
                  separatorBuilder: (context, index) => Divider(
                    color: Palette.white10,
                    height: 0.5,
                    thickness: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    final item = sales[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.02,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "#${item.invoiceNo}",
                                style: GoogleFonts.urbanist(
                                  color: Palette.white38,
                                  fontSize: width * 0.03,
                                ),
                              ),
                              SizedBox(height: height * 0.005),
                              Text(
                                item.customerName,
                                style: GoogleFonts.urbanist(
                                  color: Palette.white,
                                  fontSize: width * 0.038,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                item.status,
                                style: GoogleFonts.urbanist(
                                  color: _getStatusColor(item.status),
                                  fontSize: width * 0.032,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: height * 0.005),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "SAR. ",
                                      style: GoogleFonts.urbanist(
                                        color: Palette.white38,
                                        fontSize: width * 0.03,
                                      ),
                                    ),
                                    TextSpan(
                                      text: item.amount.toString(),
                                      style: GoogleFonts.urbanist(
                                        color: Palette.white,
                                        fontSize: width * 0.035,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(color: Palette.accentBlue),
              ),
              error: (e, _) => Center(
                child: Text(
                  e.toString(),
                  style: GoogleFonts.urbanist(color: Palette.error),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "pending":
        return Palette.statusPending;
      case "invoiced":
        return Palette.statusInvoiced;
      case "cancelled":
        return Palette.white38;
      default:
        return Palette.white;
    }
  }
}
