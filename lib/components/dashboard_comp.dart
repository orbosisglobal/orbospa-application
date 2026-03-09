import 'package:flutter/material.dart';
import 'package:spaclubapp/components/filter.dart';
import 'package:spaclubapp/constant.dart';
import 'package:spaclubapp/typography.dart';


class DashboardComp {

  Color bgColor = pri;
  
  Widget buildSearchBar(context) {
    return Container(
      height: 50,
      width: w/1.2,
      padding: EdgeInsets.only(left: 2,right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search by spa name",
                prefixIcon: Icon(Icons.search, color: Colors.grey,size: 30,),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.tune_outlined, color: Colors.black),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (context) => const FilterSheet(),
                    );
                  },
                ),
                hintStyle: TextStyle(color: Colors.grey,fontSize: bodySmall),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }


  


}