import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class StaticSlider extends StatefulWidget {
  const StaticSlider({super.key});

  @override
  State<StaticSlider> createState() => _StaticSliderState();
}

class _StaticSliderState extends State<StaticSlider> {
  int currentIndex = 0;

  final List<String> images = [
    "https://images.unsplash.com/photo-1544161515-4ab6ce6db874",
    "https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=1200&fit=crop",
    "https://images.unsplash.com/photo-1588776814546-1ffcf47267a5",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // 🔥 Slider
        CarouselSlider(
          options: CarouselOptions(
            autoPlay: true,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            enableInfiniteScroll: true,
            scrollPhysics: const BouncingScrollPhysics(),
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          items: images.map((url) {
            return AspectRatio(
              aspectRatio: 16 / 9, // ✅ Change to match your image ratio
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.grey.shade100,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    url,
                    fit: BoxFit.fill, // ✅ No crop, no zoom, no letterbox
                    width: double.infinity,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                              : null,
                          color: Color(0xFFCBA0CF),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(Icons.broken_image,
                            size: 50, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 8),

        // 🔥 Dots Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: images.asMap().entries.map((entry) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: currentIndex == entry.key ? 18 : 6,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: currentIndex == entry.key

                    ?  Color(0xFFCBA0CF)
                    : Colors.grey.shade300,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}


// ─────────────────────────────────────────────
// Bottom Image Slider (Asset Images)
// ─────────────────────────────────────────────

class BottomImageSlider extends StatefulWidget {
  const BottomImageSlider({super.key});

  @override
  State<BottomImageSlider> createState() => _BottomImageSliderState();
}

class _BottomImageSliderState extends State<BottomImageSlider> {
  int currentIndex = 0;

  final List<String> bottomImages = [
    "assets/images/bottom_slider.png",
    "assets/images/bottom_slider1.png",
    "assets/images/bottom_slider2.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // 🔥 Slider
        CarouselSlider(
          options: CarouselOptions(
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            enableInfiniteScroll: true,
            scrollPhysics: const BouncingScrollPhysics(),
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          items: bottomImages.map((imagePath) {
            return AspectRatio(
              aspectRatio: 16 / 9, // ✅ Change to match your image ratio
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.grey.shade100,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.fill,  // ✅ No crop, no zoom, no letterbox
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(Icons.broken_image,
                            size: 50, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 8),

        // 🔥 Dots Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: bottomImages.asMap().entries.map((entry) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: currentIndex == entry.key ? 18 : 6,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: currentIndex == entry.key
                    ? Colors.green
                    : Colors.grey.shade300,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}