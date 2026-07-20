import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:swift_meal/features/home/widgets/card_item.dart';
import 'package:swift_meal/features/home/widgets/food_category.dart';
import 'package:swift_meal/features/home/widgets/search_field.dart';
import 'package:swift_meal/features/home/widgets/user_header.dart';
import 'package:swift_meal/features/product/views/product_details_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List category = ["All", "Combo", "Sliders", "Classic"];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              toolbarHeight: 230.h,
              flexibleSpace: Padding(
                padding: REdgeInsets.only(top: 38, right: 20, left: 20),
                child: Column(
                  children: [UserHeader(), Gap(20.h), SearchField()],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: REdgeInsets.symmetric(horizontal: 19, vertical: 5),
                child: FoodCategory(
                  selectedIndex: selectedIndex,
                  category: category,
                ),
              ),
            ),

            SliverPadding(
              padding: REdgeInsets.symmetric(horizontal: 15),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  childCount: 8,
                  (context, index) => GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ProductDetailsView();
                        },
                      ),
                    ),
                    child: CardItem(
                      image: "assets/test/test.png",
                      text: "Cheeseburger",
                      desc: "Wendy's Burger",
                      rate: "4.9",
                    ),
                  ),
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.79,
                  mainAxisSpacing: 31.h,
                  crossAxisSpacing: 22.w,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
