import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/components/spa_shop_comp.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/modals/category_modal.dart';
import 'package:spaclubapp/modals/item_modal.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/services/api_call.dart';
import 'package:spaclubapp/services/url_method.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/utils/global_fun.dart';
import 'package:spaclubapp/utils/loader.dart';
import 'package:spaclubapp/views/Item_detail.dart';
import 'package:spaclubapp/views/item_cart.dart';
import 'package:spaclubapp/widgets/text.dart';
import 'package:badges/badges.dart' as badges;

class SpaShop extends StatefulWidget {
  const SpaShop({super.key});

  @override
  State<SpaShop> createState() => _SpaShopPageState();
}

class _SpaShopPageState extends State<SpaShop>
    with SingleTickerProviderStateMixin {
  TabController? tabController;

  List<CategoryModal> categoriesList = [];

  List<ItemsModal> allItems = [];

  List<ItemsModal> filteredList = [];

  bool loader = false;
  bool loader1 = true;

  int? index;
  int? currentIndex;
  int selectedIndex = 0;
  String selectedTab = '';
  String selectedTabId = '';

  @override
  void initState() {
    super.initState();
    responseGetCategory();
    // Future.delayed(
    //   Duration(seconds: 1),
    //   () {
    //     index = categoriesList.length -1;
    //     selectedTab = categoriesList[index!].category.toString();
    //     tabController!.index = index!;
    //     loader = false;
    //   },
    // );
  }

  @override
  void dispose() {
    tabController!.dispose();
    super.dispose();
  }

  // FILTER ITEMS
  void getFilteredItems(CategoryModal cat) {
    if (cat.category == "All") {
      filteredList = List.from(allItems);
      setState(() {
        loader1 = false;
      });
      return;
    }
    filteredList =
        allItems.where((item) => item.subtitle == cat.category).toList();
    Future.delayed(
      Duration(seconds: 2),
      () {
        setState(() {
          loader1 = false;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: tabController == null
          ? Container()
          : Scaffold(
              backgroundColor: secBg,
              appBar: AppBar(
                backgroundColor: pri,
                centerTitle: true,
                elevation: 0,
                automaticallyImplyLeading: false,
                title: TextWidget(
                  text: "Spa Shop",
                  fontsize: bodyLarge + 2,
                  fontWeight: bold,
                  color: priBg,
                ),
                actions: [buildCartIcon(), SizedBox(width: 10)],
              ),
              body: buildBody()),
    );
  }

  Widget buildBody() {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: 80,
                color: priBg,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: RotatedBox(
                      quarterTurns: -1,
                      child: TabBar(
                        indicatorPadding: EdgeInsets.zero,
                        padding: const EdgeInsets.only(top: 10),
                        dividerHeight: 0,
                        controller: tabController,
                        onTap: (value) {
                          setState(() {
                            if (tabController!.index != selectedIndex) {
                              loader = true;
                            }
                          });
                        },
                        isScrollable: true,
                        labelColor: pri,
                        unselectedLabelColor: Colors.black54,
                        indicatorColor: pri,
                        indicatorWeight: 4,
                        tabAlignment: TabAlignment.values.last,
                        tabs: categoriesList.reversed
                            .map(
                              (key) => RotatedBox(
                                quarterTurns: 1,
                                child: Tab(
                                  icon: key.category != null
                                      ? key.image == ''
                                          ? Image.asset(
                                              'assets/images/spa_all_category.png',
                                              height: 35,
                                            )
                                          : CircleAvatar(
                                              radius: 25,
                                              backgroundColor:
                                                  selectedTab == key.category
                                                      ? Colors.lightGreen[100]
                                                      : secBg,
                                              child: CachedNetworkImage(
                                                  imageUrl: '${key.image}',
                                                  height: 35))
                                      : Image.asset(
                                          'assets/images/spa_all_category.png',
                                          height: 35,
                                        ),
                                  child: selectedTab != key.category
                                      ? Expanded(
                                          flex: 2,
                                          child: TextWidget(
                                            text: GlobalFunctions()
                                                .capitalize("${key.category}"),
                                            fontsize: bodySmall,
                                            fontWeight: semiBold,
                                            maxline: 1,
                                            oflow: TextOverflow.ellipsis,
                                          ),
                                        )
                                      : Expanded(
                                          flex: 2,
                                          child: TextWidget(
                                            text: GlobalFunctions()
                                                .capitalize("${key.category}"),
                                            fontsize: bodySmall + 1,
                                            fontWeight: semiBold,
                                            maxline: 1,
                                            oflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Expanded(
            child: loader1
                ? Padding(
                    padding: const EdgeInsets.all(12),
                    child: SpaShopComp().shimmerEffect(context),
                  )
                : filteredList.isEmpty
                    ? GlobalFunctions().buildEmptyList("No products found", "",
                        image: "assets/images/spa-items.png")
                    : cardSection()),
      ],
    );
  }

  Widget cardSection() {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          loader1 = true;
        });
        getFilteredItems(categoriesList[selectedIndex]);
      },
      child: SizedBox(
        height: h,
        child: GridView.builder(
          itemCount: filteredList.length,
          physics: const AlwaysScrollableScrollPhysics(),
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: GlobalFunctions().isTablet(context) ? 4 : 2,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
            childAspectRatio: GlobalFunctions().isTablet(context)
                ? GlobalFunctions().isPortrait(context)
                    ? 0.46
                    : 0.7
                : 0.54, // Width to height ratio of each item
          ),
          itemBuilder: (context, index) {
            return spaItemCard(index);
          },
        ),
      ),
    );
  }

  Widget spaItemCard(index) {
    return Stack(
      children: [
        Card(
          elevation: 2,
          color: priBg,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ItemDetail(
                          item: filteredList[index],
                        ),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16)),
                        child: Image.network(
                          filteredList[index].image.toString(),
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(
                        filteredList[index].title ?? "NA",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        filteredList[index].price.toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
              buildCartBttn(index)
            ],
          ),
        ),
      ],
    );
  }

  Widget buildCartBttn(int index) {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        int count = dataProvider.getCount(filteredList[index].id);

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: pri,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                if (count > 0)
                  InkWell(
                    onTap: () =>
                        dataProvider.removeProduct(filteredList[index]),
                    child: Icon(Icons.remove, color: priBg),
                  ),

                InkWell(
                  onTap: () {
                    if (count == 0) {
                      dataProvider.addProduct(filteredList[index]);
                    }
                  },
                  child: Text(
                    count == 0 ? "Add" : count.toString(),
                    style: TextStyle(
                      color: priBg,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                if (count > 0)
                  InkWell(
                    onTap: () =>
                        dataProvider.addProduct(filteredList[index]),
                    child: Icon(Icons.add, color: priBg),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }


  Widget buildCartIcon() {
    var dataCotroller = Provider.of<DataProvider>(context, listen: true);
    var cartCount = dataCotroller.cartItems.length;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (BuildContext context) => ItemCart()),
        );
      },
      child: Container(
        height: 45,
        width: 45,
        margin: const EdgeInsets.only(right: 15.0),
        decoration: BoxDecoration(
          color: priBg,
          borderRadius: BorderRadius.circular(100.0),
        ),
        child: cartCount < 1
            ? Center(
                child: Icon(
                  CupertinoIcons.cart,
                  color: Colors.black,
                  size: 24,
                ),
              )
            : badges.Badge(
                position: badges.BadgePosition.custom(
                  top: cartCount > 9 ? 3 : 1,
                  end: cartCount > 9 ? 7 : 8,
                ),
                badgeStyle: badges.BadgeStyle(
                  badgeColor: Colors.red.shade400,
                ),
                badgeContent: TextWidget(
                  text: cartCount > 9 ? '9+' : '$cartCount',
                  color: Colors.white,
                  fontsize: cartCount > 9 ? 9 : bodySmall,
                ),
                child: Center(
                  child: Icon(
                    CupertinoIcons.cart,
                    color: pri,
                    size: 24,
                  ),
                ),
              ),
      ),
    );
  }

  // APi CALLS

  responseShopItems() {
    Future yourFutureString = ApiCall().globalApiCall(
        context, UrlMethod().shopItemsUrl, UrlMethod().getMethod, null);
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        List<dynamic> list = jsonResponse['data']['data'];
        if (status == 200) {
          setState(() {
            allItems = list.isNotEmpty
                ? List<ItemsModal>.from(
                    list.map((data) => ItemsModal.fromJson(data)))
                : [];
            filteredList = List.from(allItems);
          });
        } else {
          setState(() {
            allItems = [];
            loader1 = false;
          });
        }
      }).catchError((error) {
        setState(() {
          allItems = [];
          loader1 = false;
        });
      });
    }).catchError((error) {
      setState(() {
        allItems = [];
        loader1 = false;
      });
    });
  }

  responseGetCategory() {
    Future yourFutureString = ApiCall().globalApiCall(
        context, UrlMethod().categoryUrl, UrlMethod().getMethod, null);
    yourFutureString.then((value) {
      dynamic futureString = value.stream.bytesToString();
      var status = value.statusCode;
      futureString.then((value) {
        dynamic jsonResponse = jsonDecode(value);
        List<dynamic> list = jsonResponse['data'];
        if (status == 200) {
          setState(() {
            categoriesList = list.isNotEmpty
                ? List<CategoryModal>.from(
                    list.map((data) => CategoryModal.fromJson(data)))
                : [];
            // categoriesList.insert(0, "All");
            categoriesList.insert(
              0,
              CategoryModal(
                image: "",
                category: "All",
              ),
            );
          });
          responseShopItems();
          tabController =
              TabController(length: categoriesList.length, vsync: this);

          if (categoriesList.isNotEmpty) {
            index = categoriesList.length - 1;
            selectedTab = categoriesList[index!].category.toString();
            tabController!.index = index!;
            getFilteredItems(categoriesList[index!]);
          }

          /// Add listener here
          tabController!.addListener(() {
            if (!tabController!.indexIsChanging) {
              filteredList.clear();

              selectedIndex = categoriesList.length - 1 - tabController!.index;
              selectedTab = categoriesList[selectedIndex].category.toString();
              setState(() {
                loader1 = true;
              });
              getFilteredItems(categoriesList[selectedIndex]);
            }
          });
        } else {
          setState(() {
            categoriesList = [];
            loader = false;
          });
        }
      }).catchError((error) {
        setState(() {
          categoriesList = [];
          loader = false;
        });
      });
    }).catchError((error) {
      setState(() {
        categoriesList = [];
        loader = false;
      });
    });
  }
}
