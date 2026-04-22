import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/sales_model.dart';
import '../../auth/controller/auth_controller.dart';
import '../repository/sales_repository.dart';

final salesRepositoryProvider = Provider((ref) => SalesRepository());

final salesControllerProvider =
    StateNotifierProvider<SalesController, AsyncValue<List<SaleModel>>>((ref) {
      return SalesController(ref);
    });

class SalesController extends StateNotifier<AsyncValue<List<SaleModel>>> {
  final Ref ref;

  SalesController(this.ref) : super(const AsyncLoading()) {
    loadSales();
  }

  int page = 1;

  List<SaleModel> allSales = [];
  String searchQuery = "";
  Map<String, dynamic> activeFilter = {};

  Future<void> loadSales() async {
    try {
      state = const AsyncLoading();

      final userId = int.parse(
        await ref.read(secureStorageProvider).read(key: 'user_id') ?? "0",
      );

      final sales = await ref
          .read(salesRepositoryProvider)
          .fetchSales(userId, page);

      allSales = sales;
      _applyAll();
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  void search(String query) {
    searchQuery = query;
    _applyAll();
  }

  void applyFilter(Map<String, dynamic> filter) {
    activeFilter = filter;
    _applyAll();
  }

  void resetFilters() {
    activeFilter = {};
    searchQuery = "";
    state = AsyncData(allSales);
  }

  void _applyAll() {
    List<SaleModel> filtered = List.from(allSales);

    if (searchQuery.trim().isNotEmpty) {
      filtered = filtered.where((e) {
        return e.customerName.toLowerCase().contains(
              searchQuery.toLowerCase(),
            ) ||
            e.invoiceNo.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    if (activeFilter['status'] != null &&
        activeFilter['status'] != "" &&
        activeFilter['status'] != "All") {
      filtered = filtered.where((e) {
        return e.status.trim().toLowerCase() ==
            activeFilter['status'].toString().trim().toLowerCase();
      }).toList();
    }

    if (activeFilter['customer'] != null &&
        activeFilter['customer'] != "All Customers") {
      filtered = filtered.where((e) {
        return e.customerName.trim().toLowerCase() ==
            activeFilter['customer'].toString().trim().toLowerCase();
      }).toList();
    }

    DateTime? from = activeFilter['fromDate'];
    DateTime? to = activeFilter['toDate'];

    final range = activeFilter['range'];

    if (range == "Today") {
      final now = DateTime.now();
      from = DateTime(now.year, now.month, now.day);
      to = from;
    } else if (range == "This Week") {
      final now = DateTime.now();
      from = now.subtract(Duration(days: now.weekday - 1));
      from = DateTime(from.year, from.month, from.day);
      to = from.add(const Duration(days: 6));
    } else if (range == "This Month") {
      final now = DateTime.now();
      from = DateTime(now.year, now.month, 1);
      to = DateTime(now.year, now.month + 1, 0);
    }

    if (range != null && range != "All Dates" && from != null && to != null) {
      filtered = filtered.where((e) {
        final saleDate = DateTime.tryParse(e.date);
        if (saleDate == null) return false;

        final checkDate = DateTime(saleDate.year, saleDate.month, saleDate.day);

        return !checkDate.isBefore(from!) && !checkDate.isAfter(to!);
      }).toList();
    }

    state = AsyncData(filtered);
  }
}
