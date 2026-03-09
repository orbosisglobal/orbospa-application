
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spaclubapp/main.dart';
import 'package:spaclubapp/modals/item_modal.dart';
import 'package:spaclubapp/plugins/data_provider.dart';
import 'package:spaclubapp/typography.dart';
import 'package:spaclubapp/views/item_cart.dart';
import 'package:spaclubapp/widgets/text.dart';

class ItemDetail extends StatefulWidget {
  final ItemsModal item;

   ItemDetail({super.key, required this.item});

  @override
  State<ItemDetail> createState() => _ItemDetailState();
}

class _ItemDetailState extends State<ItemDetail> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("line no 20 -> ${widget.item.image}");
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: buildBody(),
      bottomNavigationBar: buildAddToCartBttn(),
      // Bottom Buy Now Bar
    );
  }

  PreferredSizeWidget appBar(){
    return PreferredSize(
      preferredSize: Size.fromHeight(300),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
            child: Image.network(
              widget.item.image.toString(),
              height: 290,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.white.withOpacity(0.9),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.deepPurple),
                onPressed: () => Navigator.pop(navigatorKey.currentState!.context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBody(){
    return Column(
      children: [
        // Product Image
        const SizedBox(height: 20),
        // Scrollable content
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  widget.item.title ?? "NA",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 8),

                // Price
                Text(
                  widget.item.price.toString(),
                  style: const TextStyle(
                    color: Colors.purple,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // Description Title
                const Text(
                  "Description",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),

                // Description Content
                Text(
                  widget.item.description ??
                      "Experience the finest spa and wellness product crafted to provide relaxation and rejuvenation.",
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildAddToCartBttn() {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        int count = dataProvider.getCount(widget.item.id);
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: pri,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: (){
                    if(count == 0){
                    dataProvider.addProduct(widget.item);
                    }
                    else{
                     Navigator.push(context, MaterialPageRoute(builder: (context) => ItemCart()));
                    }
                  },
                  child: Container(
                    width: 150,
                    height: 50,
                    child: Center(child: TextWidget(text: "Book Now",fontsize: bodyLarge,fontWeight: bold,color: priBg,)),
                  ),
                ),
                if(count > 0)
                Container(
                  width: 150,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        icon:  Icon(Icons.remove, color: pri),
                        onPressed: () {
                          dataProvider.removeProduct(widget.item);
                        },
                      ),
                      TextWidget(
                        text: count.toString(),
                        fontsize: bodyLarge,
                        fontWeight: bold,
                      ),
                      IconButton(
                        icon:  Icon(Icons.add, color: pri),
                        onPressed: () {
                          dataProvider.addProduct(widget.item);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
