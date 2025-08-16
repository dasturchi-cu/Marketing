import 'package:dokon_savdo_online/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _items = [
    OnboardingItem(
      description:
      "Eng yangi moda yo'nalishlarini o'rganing va o'zingizning noyob uslubingizni toping",
      title: "Eng so'nggi tendentsiyalarni kashf eting",
      image: "assets/images/9afb5c50-b6e7-4830-b6cf-9526d3ae1a88.png",
    ),
    OnboardingItem(
      description:
      "Dunyo bo'ylab eng yaxshi brendlarning yuqori sifatli mahsulotlarini xarid qiling",
      title: "Sifatli Mahsulotlar",
      image: "assets/images/8162e1fa-6906-4dff-b813-51f2136695d8.png",
    ),
    OnboardingItem(
      description:
      "",
      title: "Oson xarid qilish",
      image: "assets/images/dfa11673-987b-46a0-a11a-fddefbd80493.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _items.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    _items[index].image,
                    height: MediaQuery.of(context).size.height * 0.4,
                  ),
                  const SizedBox(height: 40),

                  Text(
                    _items[index].title,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.withColor(
                      AppTextStyle.h1,
                      Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      _items[index].description,
                      style: AppTextStyle.withColor(
                        AppTextStyle.bodyLarge,
                        isDark ? Colors.grey[4400]! : Colors.grey[600]!,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              );
            },
          ),
          Positioned(
            bottom: 16,
            child: Row(
              children: [

              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingItem {
  final String image;
  final String title;
  final String description;

  OnboardingItem({
    required this.description,
    required this.title,
    required this.image,
  });
}
