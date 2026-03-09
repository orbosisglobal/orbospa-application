import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';                      // ← Provider import
import 'package:spaclubapp/components/filter.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/main.dart';
import 'package:spaclubapp/plugins/data_provider.dart';       // ← DataProvider import
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/global_fun.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/views/notification.dart';
import 'package:spaclubapp/views/spa_detail.dart';
import 'package:spaclubapp/widgets/text.dart';

import '../widgets/static_slider_dashboard.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  // ──────────────────────────────────────────
  //  Sirf UI-specific state yahan rakho
  //  Spa list, loader, categories — sab DataProvider mein hai
  // ──────────────────────────────────────────
  List<String> servicesList = [
    "All",
    "Body Massage",
    "Face Massage",
    "Foot Massage",
  ];

  List<Map<String, dynamic>> filterOptions = [
    {"label": "Low To High", "value": false},
    {"label": "High To Low", "value": false},
    {"label": "Newest First", "value": false},
  ];

  bool isFilterSelected = false;
  OverlayEntry? _filterOverlay;
  final LayerLink _filterLink = LayerLink();
  int selectedIndex = 0;

  TextEditingController searchController = TextEditingController();

  // ──────────────────────────────────────────
  //  initState — provider.fetchSpaServices() call karo
  //  setState() se loader manage mat karo — provider karega
  // ──────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    // context.read() use karo initState mein — watch() yahan kaam nahi karta
    final provider = context.read<DataProvider>();
    GlobalFunctions().getCurrentPosition(context).then((_) {
      provider.fetchSpaServices(context);  // ← Provider se API call
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    w = MediaQuery.of(context).size.width;
    h = MediaQuery.of(context).size.height;

    // ══════════════════════════════════════════
    //  context.watch<DataProvider>() — yahi hai proper provider use
    //  Jab bhi DataProvider notifyListeners() call karega,
    //  sirf yeh build() dobara chalega — poora widget tree nahi
    // ══════════════════════════════════════════
    final provider = context.watch<DataProvider>();

    return Scaffold(
        appBar: appBar(provider),   // ← provider pass karo
        body: provider.loader       // ← provider.loader use karo, local loader nahi
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [LoadersUtils().buildHexagonDotsLoader()],
        )
            : provider.spaServicesList.isNotEmpty  // ← provider.spaServicesList
            ? buildBody(provider)
            : buildEmptyList());
  }

  // ──────────────────────────────────────────
  //  buildBody — provider receive karta hai
  // ──────────────────────────────────────────
  Widget buildBody(DataProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: RefreshIndicator(
        onRefresh: () async {
          // Refresh pe provider ka method call karo, setState() mat karo
          await context.read<DataProvider>().fetchSpaServices(context);
        },
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.only(bottom: kBottomNavigationBarHeight + 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StaticSlider(),
                SizedBox(height: 10),
                SizedBox(
                  height: 110,
                  child: buildCategoryChips(provider), // ← provider pass
                ),
                SizedBox(height: 10),
                buildNearSpa(provider),                // ← provider pass
                SizedBox(height: 10),
                const BottomImageSlider(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ──────────────────────────────────────────
  //  Category Chips — provider se data aata hai
  // ──────────────────────────────────────────
  Widget buildCategoryChips(DataProvider provider) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: provider.categoryChips.length,  // ← provider.categoryChips
      itemBuilder: (context, index) {
        bool isSelected = provider.selectedCategory == provider.categoryChips[index];
        return GestureDetector(
          onTap: () {
            // setState() hatao — provider ka method call karo
            context.read<DataProvider>().filterByCategory(provider.categoryChips[index]);
          },
          child: Container(
            width: 80,
            margin: EdgeInsets.only(right: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: isSelected ? pri.withOpacity(0.15) : priBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? pri : Colors.black12,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: provider.categoryChips[index] == "All"
                      ? Icon(Icons.apps_rounded,
                      color: isSelected ? pri : Colors.grey, size: 30)
                      : ClipRRect(
                    borderRadius: BorderRadius.circular(11),
                    child: CachedNetworkImage(
                      imageUrl: provider.categoryImageMap[provider.categoryChips[index]] ?? '',
                      fit: BoxFit.cover,
                      width: 70,
                      height: 70,
                      placeholder: (context, url) => Center(
                        child: Icon(Icons.spa_outlined,
                            color: Colors.grey, size: 28),
                      ),
                      errorWidget: (context, url, error) =>
                          Icon(Icons.spa_outlined, color: Colors.grey, size: 28),
                    ),
                  ),
                ),
                SizedBox(height: 6),
                SizedBox(
                  height: 32,
                  child: Text(
                    provider.categoryChips[index],
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? pri : Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ──────────────────────────────────────────
  //  AppBar — provider receive karta hai
  // ──────────────────────────────────────────
  PreferredSize appBar(DataProvider provider) {
    return PreferredSize(
      preferredSize: Size.fromHeight(160),
      child: SafeArea(
        top: true,
        bottom: true,
        child: AppBar(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          flexibleSpace: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildCityDropdown(provider),  // ← provider pass
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.tune_outlined, color: Colors.black),
                          onPressed: () async {
                            final result = await showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              shape: const RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.vertical(top: Radius.circular(20)),
                              ),
                              builder: (context) => const FilterSheet(),
                            );
                            logger.i("Filter result: $result");
                            if (result != null) {
                              // applyFilters() hata ke provider ka method call karo
                              context.read<DataProvider>().applyAdvancedFilters(result);
                            }
                          },
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Notifications()));
                          },
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: priBg,
                            child: Icon(Icons.notifications_none_outlined),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                SizedBox(height: 8),
                TextWidget(
                  text: "Hey, ${userName?.split(" ")[0] ?? "NA"}",
                  fontsize: bodyLarge,
                  fontWeight: bold,
                  color: secText,
                ),
                SizedBox(height: 8),
                buildSearchBar(provider),  // ← provider pass
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ──────────────────────────────────────────
  //  Search Bar
  // ──────────────────────────────────────────
  Widget buildSearchBar(DataProvider provider) {
    return Container(
      height: 50,
      padding: EdgeInsets.only(left: 2, right: 10),
      decoration: BoxDecoration(
        color: priBg,
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextField(
        controller: searchController,
        onSubmitted: (value) {
          FocusScope.of(context).unfocus();
          // setState() hatao — provider ka method call karo
          context.read<DataProvider>().searchSpaServices(
            context,
            searchController.text,
            selectedIndex == 0 ? "" : servicesList[selectedIndex],
          );
        },
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search, color: Colors.grey, size: 30),
          hintText: "Search by spa city,spa,etc",
          hintStyle: TextStyle(color: Colors.grey, fontSize: bodySmall),
          border: InputBorder.none,
        ),
      ),
    );
  }

  // ──────────────────────────────────────────
  //  City Dropdown — provider se data aata hai
  // ──────────────────────────────────────────
  Widget buildCityDropdown(DataProvider provider) {
    return Container(
      width: 160,
      height: 42,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade300),
        color: priBg,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: provider.selectedCity,        // ← provider.selectedCity
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey),
          items: provider.cityList.map((city) {  // ← provider.cityList
            return DropdownMenuItem(
              value: city,
              child: Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      color: city == "All" ? Colors.grey : pri, size: 16),
                  SizedBox(width: 5),
                  Text(city, style: TextStyle(fontSize: 13)),
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            // setState() hatao — provider ka method
            context.read<DataProvider>().filterByCity(value!);
          },
        ),
      ),
    );
  }

  // ──────────────────────────────────────────
  //  Near Spa List — provider se data aata hai
  // ──────────────────────────────────────────
  Widget buildNearSpa(DataProvider provider) {
    return SizedBox(
      height: h * 0.22 + 96,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: provider.spaServicesList.length,  // ← provider.spaServicesList
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => SpaDetail(
                    image: provider.spaServicesList[index].image!,
                    spaId: provider.spaServicesList[index].categoryId!,
                    id: provider.spaServicesList[index].id!,
                    title: "${provider.spaServicesList[index].category}",
                    subTitle: provider.spaServicesList[index].subtitle,
                    price: '${provider.spaServicesList[index].price}',
                  ),
                ));
              },
              child: SizedBox(
                width: w * 0.7,
                child: buildSpaCard(index, provider),  // ← provider pass
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildSpaCard(int index, DataProvider provider) {
    return Card(
      color: priBg,
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: h * 0.22,
                        width: double.infinity,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: CachedNetworkImage(
                            imageUrl: provider.spaServicesList[index].image ?? "",
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                Center(child: CircularProgressIndicator()),
                            errorWidget: (context, url, error) => Icon(Icons.error),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                buildPriceTag(index, provider),
              ],
            ),
            buildCardBottomDetails(index, provider),
          ],
        ),
      ),
    );
  }

  Widget buildPriceTag(int index, DataProvider provider) {
    return Positioned(
      bottom: 10,
      right: 20,
      child: Container(
        height: 35,
        width: 100,
        decoration:
        BoxDecoration(color: priBg, borderRadius: BorderRadius.circular(20)),
        child: Center(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text:
                  '₹${double.parse(provider.spaServicesList[index].price!).toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: bodySmall,
                    fontWeight: bold,
                    color: Colors.black,
                  ),
                ),
                TextSpan(
                  text: '/Hr',
                  style: TextStyle(fontSize: bodySmall),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCardBottomDetails(int index, DataProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                TextWidget(
                  text: "${provider.spaServicesList[index].category}",
                  fontsize: bodyLarge,
                  fontWeight: bold,
                  maxline: 2,
                  oflow: TextOverflow.ellipsis,
                ),
                TextWidget(
                  text:
                  "${provider.spaServicesList[index].city}, ${provider.spaServicesList[index].state}",
                  fontsize: bodyMedium,
                  color: secText,
                ),
              ],
            ),
          ),
          Container(
            height: 35,
            width: 70,
            decoration:
            BoxDecoration(color: secBg, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.yellow),
                SizedBox(width: 5),
                TextWidget(text: "4.8", fontsize: bodyMedium, fontWeight: bold),
                SizedBox(width: 5),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────
  //  Empty State (same as before)
  // ──────────────────────────────────────────
  Widget buildEmptyList() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.spa_outlined, size: 50),
          const SizedBox(height: 20),
          const Text(
            'No Spa Services Available',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Try adjusting your filters or check back later!',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────
  //  Filter Overlay (same as before — UI only)
  // ──────────────────────────────────────────
  Widget buildFilterIcon(int selectedIndex) {
    return GestureDetector(
      onTap: toggleFilterPopup,
      child: AnimatedContainer(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: priBg,
          border: Border.all(color: Colors.black12),
        ),
        child: Icon(Icons.filter_alt_rounded, color: secText, size: 20),
      ),
    );
  }

  void toggleFilterPopup() {
    if (_filterOverlay == null) {
      _filterOverlay = _createFilterOverlay();
      Overlay.of(context).insert(_filterOverlay!);
    } else {
      _filterOverlay?.remove();
      _filterOverlay = null;
    }
  }

  OverlayEntry _createFilterOverlay() {
    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: toggleFilterPopup,
              child: Container(),
            ),
          ),
          CompositedTransformFollower(
            link: _filterLink,
            showWhenUnlinked: false,
            offset: const Offset(0, 45),
            child: Material(
              elevation: 6,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 150,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: priBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: filterOptions.map((item) {
                    return Row(
                      children: [
                        Checkbox(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4)),
                          value: item["value"],
                          onChanged: (val) {
                            setState(() {
                              for (var opt in filterOptions) {
                                opt["value"] = false;
                              }
                              item["value"] = val!;
                              isFilterSelected = filterOptions
                                  .any((opt) => opt["value"] == true);
                            });
                            _refreshOverlay();
                          },
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity:
                          const VisualDensity(horizontal: -4, vertical: -4),
                        ),
                        Expanded(
                          child: TextWidget(
                              text: item["label"], fontsize: bodySmall),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _refreshOverlay() {
    _filterOverlay?.remove();
    _filterOverlay = _createFilterOverlay();
    Overlay.of(context).insert(_filterOverlay!);
  }
}