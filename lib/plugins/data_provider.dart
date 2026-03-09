import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/modals/booking_modal.dart';
import 'package:spaclubapp/modals/item_modal.dart';
import 'package:spaclubapp/modals/spa_service_modal.dart';
import 'package:spaclubapp/modals/spaa_modal.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';

class DataProvider with ChangeNotifier {
  // ──────────────────────────────────────────
  //  CART STATE
  // ──────────────────────────────────────────
  List<ItemsModal> cartItems = [];
  double totalCartValue = 0.0;
  double totalCartValueGST = 0.0;

  // ──────────────────────────────────────────
  //  BOOKING STATE
  // ──────────────────────────────────────────
  final List<BookingModel> _bookings = [];
  List<BookingModel> get booking => _bookings;

  // ──────────────────────────────────────────
  //  SERVICE STATE
  // ──────────────────────────────────────────
  final List<ServiceModal> servicesList = [];
  List<ServiceModal> get service => servicesList;

  // ──────────────────────────────────────────
  //  SPA LIST STATE
  // ──────────────────────────────────────────
  List<SpaaModal> _allSpaServices = [];
  List<SpaaModal> _spaServicesList = [];
  bool _loader = true;

  List<SpaaModal> get spaServicesList => _spaServicesList;
  List<SpaaModal> get allSpaServices => _allSpaServices;
  bool get loader => _loader;

  // Category / City filter state
  List<String> categoryChips = [];
  Map<String, String> categoryImageMap = {};
  List<String> cityList = [];
  String selectedCategory = "All";
  String selectedCity = "Indore";
  bool _categoryFilterActive = false; // ← jab category select ho, city ignore hogi

  // ──────────────────────────────────────────
  //  API: Dashboard data fetch
  // ──────────────────────────────────────────
  Future<void> fetchSpaServices(BuildContext context) async {
    _loader = true;
    notifyListeners();

    try {
      final response = await ApiCall().globalApiCall(
          context, UrlMethod().dashboardUrl, UrlMethod().getMethod, null);

      final bodyString = await response.stream.bytesToString();
      final status = response.statusCode;
      final jsonResponse = jsonDecode(bodyString);
      final List<dynamic> list = jsonResponse['records'];

      if (status == 200) {
        _allSpaServices = list.isNotEmpty
            ? list.map((data) => SpaaModal.fromJson(data)).toList()
            : [];

        // Unique categories
        categoryChips = [
          "All",
          ..._allSpaServices
              .map((e) => e.category ?? '')
              .where((c) => c.isNotEmpty)
              .toSet()
              .toList()
        ];

        // Category → image map
        categoryImageMap = {};
        for (var spa in _allSpaServices) {
          final cat = spa.category ?? '';
          if (cat.isNotEmpty && !categoryImageMap.containsKey(cat)) {
            categoryImageMap[cat] = spa.image ?? '';
          }
        }

        // City list
        cityList = [
          "All",
          ..._allSpaServices
              .map((e) => e.city ?? '')
              .where((c) => c.isNotEmpty)
              .toSet()
              .toList()
        ];

        // Reset to default — Indore city filter, no category
        _categoryFilterActive = false;
        selectedCategory = "All";
        selectedCity = "Indore";
        _applyLocalFilters();

      } else {
        _spaServicesList = [];
      }
    } catch (e) {
      _spaServicesList = [];
    }

    _loader = false;
    notifyListeners();
  }

  // ──────────────────────────────────────────
  //  API: Search
  // ──────────────────────────────────────────
  Future<void> searchSpaServices(
      BuildContext context, String query, String selectedServiceTab) async {
    _loader = true;
    notifyListeners();

    final body = query.isEmpty
        ? {
      "title": selectedServiceTab.isEmpty ? "" : selectedServiceTab,
      "subtitle": "",
      "description": "",
      "city": "",
    }
        : {
      "title": "",
      "subtitle": "",
      "description": "",
      "city": query,
    };

    try {
      final response = await ApiCall().globalApiCall(
          context, UrlMethod().spaSearchUrl, UrlMethod().postMethod, body);

      final bodyString = await response.stream.bytesToString();
      final status = response.statusCode;
      final jsonResponse = jsonDecode(bodyString);
      final List<dynamic> list = jsonResponse['records'];

      if (status == 200) {
        _spaServicesList = list.isNotEmpty
            ? list.map((data) => SpaaModal.fromJson(data)).toList()
            : [];
      } else {
        _spaServicesList = [];
      }
    } catch (e) {
      _spaServicesList = [];
    }

    _loader = false;
    notifyListeners();
  }

  // ──────────────────────────────────────────
  //  LOCAL FILTERS
  // ──────────────────────────────────────────

  /// Category tap karo → us category ka saara data dikhao (city ignore)
  void filterByCategory(String cat) {
    selectedCategory = cat;
    _categoryFilterActive = cat != "All"; // "All" select = city filter wapas
    _applyLocalFilters();
    notifyListeners();
  }

  /// City dropdown change karo → category reset, city filter lage
  void filterByCity(String city) {
    selectedCity = city;
    _categoryFilterActive = false; // city change = category reset
    selectedCategory = "All";
    _applyLocalFilters();
    notifyListeners();
  }

  void _applyLocalFilters() {
    List<SpaaModal> temp = List.from(_allSpaServices);

    if (_categoryFilterActive) {
      // ── Category mode: sirf category filter, city bilkul ignore ──
      temp = temp
          .where((s) => s.category == selectedCategory)
          .toList();
    } else {
      // ── City mode: default Indore (ya jo bhi selected ho) ──
      if (selectedCity != "All") {
        temp = temp
            .where((s) =>
        s.city?.toLowerCase() == selectedCity.toLowerCase())
            .toList();
      }
    }

    _spaServicesList = temp;
    // Note: caller notifyListeners() karega
  }

  // ──────────────────────────────────────────
  //  PRICE + DATE FILTER (BottomSheet se)
  // ──────────────────────────────────────────
  void applyAdvancedFilters(Map<String, dynamic> filters) {
    final double minPrice = filters['minPrice'];
    final double maxPrice = filters['maxPrice'];
    final DateTime? startDate = filters['startDate'];
    final DateTime? endDate = filters['endDate'];

    _spaServicesList = _allSpaServices.where((spa) {
      final bool priceMatch = double.parse(spa.price!) >= minPrice &&
          double.parse(spa.price!) <= maxPrice;

      bool dateMatch = true;
      if (startDate != null && endDate != null) {
        final DateTime spaDate = DateTime.parse(spa.toDate!);
        dateMatch =
            spaDate.isAfter(startDate.subtract(const Duration(days: 1))) &&
                spaDate.isBefore(endDate.add(const Duration(days: 1)));
      }

      return priceMatch && dateMatch;
    }).toList();

    notifyListeners();
  }

  // ══════════════════════════════════════════
  //  CART FUNCTIONS
  // ══════════════════════════════════════════

  void addProduct(ItemsModal product) {
    int index = cartItems.indexWhere((i) => i.id == product.id);
    if (index != -1) {
      updateProduct(product, product.count + 1);
    } else {
      product.count = 1;
      cartItems.add(product);
      cartTotal();
      notifyListeners();
    }
  }

  void removeProduct(ItemsModal product) {
    int index = cartItems.indexWhere((i) => i.id == product.id);
    cartItems[index].count = cartItems[index].count - 1;
    if (cartItems[index].count == 0) {
      cartItems.removeWhere((item) => item.id == product.id);
    }
    cartTotal();
    notifyListeners();
  }

  void updateProduct(ItemsModal product, qty) {
    int index = cartItems.indexWhere((i) => i.id == product.id);
    cartItems[index].count = qty;
    if (cartItems[index].count == 0) {
      removeProduct(product);
    }
    cartTotal();
    notifyListeners();
  }

  int getCount(int? id) {
    try {
      return cartItems.firstWhere((item) => item.id == id).count;
    } catch (e) {
      return 0;
    }
  }

  double calculateSavings() => 0.0;

  double calculateMrp() {
    double totalMrp = 0.0;
    for (var product in cartItems) {
      totalMrp += product.price! * product.count;
    }
    return double.parse(totalMrp.toStringAsFixed(2));
  }

  double getSavedPrice(offer) {
    double price = 0.0;
    if (offer.containsKey("flatDiscount")) {
      var flatDis = double.parse(offer["flatDiscount"]);
      price = flatDis > totalCartValue ? totalCartValue : flatDis;
    } else if (offer.containsKey("offerPercentage")) {
      var value = offer["offerPercentage"].split("%");
      var tempPrice = totalCartValue * double.parse(value[0]) / 100;
      price = tempPrice > double.parse(offer['maxApplicablePrice'])
          ? double.parse(offer['maxApplicablePrice'])
          : tempPrice;
    }
    return price;
  }

  void cartTotal() {
    double total = 0.0;
    for (var item in cartItems) {
      total += (item.price! * item.count);
    }
    totalCartValue = double.parse(total.toStringAsFixed(2));
    grandTotal = totalCartValue;
    notifyListeners();
  }

  void clearCart() {
    cartItems.clear();
    totalCartValue = 0.0;
    totalCartValueGST = 0.0;
    grandTotal = 0.0;
    notifyListeners();
  }

  // ══════════════════════════════════════════
  //  BOOKING FUNCTIONS
  // ══════════════════════════════════════════

  void addBooking(BookingModel store) {
    _bookings.add(store);
    notifyListeners();
  }

  void clearBookings() {
    _bookings.clear();
    notifyListeners();
  }

  // ══════════════════════════════════════════
  //  SERVICE FUNCTIONS
  // ══════════════════════════════════════════

  void addService(ServiceModal service) {
    servicesList.add(service);
    notifyListeners();
  }

  void removeService(int id) {
    servicesList.removeWhere((service) => service.id == id);
    notifyListeners();
  }

  bool isServiceSelected(int id) {
    return servicesList.any((service) => service.id == id);
  }

  // ══════════════════════════════════════════
  //  LOGIN INFO
  // ══════════════════════════════════════════

  void saveLoginInfo(userToken, name, uEmail, uRole, uId) {
    token = userToken;
    userName = name;
    userEmail = uEmail;
    role = uRole;
    userId = uId;
    notifyListeners();
  }

  void clearLoginInfo() {
    token = "";
    userName = "";
    userEmail = "";
    role = "";
    userId = null;
    notifyListeners();
  }
}