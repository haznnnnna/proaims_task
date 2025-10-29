import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:proaims_task/feature/common/baseurl.dart';
import 'package:proaims_task/feature/homescreen/viewmodel.dart/dashboardviewmodel.dart';
import 'package:proaims_task/feature/homescreen/widgets/categories_sections.dart';
import 'package:proaims_task/feature/homescreen/widgets/featured_products.dart';
import 'package:proaims_task/feature/homescreen/widgets/goldratecard.dart';
import 'package:shimmer/shimmer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomedashboardViewModel viewmodel = Get.put(HomedashboardViewModel());

  @override
  void initState() {
  
       WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        viewmodel.homeDashboard();
    },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.menu, color: Colors.black),
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'AROOSA',
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          centerTitle: true,
          actions: const [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.notifications, color: Colors.black),
            ),
          ],
        ),
        body: viewmodel.isLoading.value
            ? _buildShimmerLoading()
            : SingleChildScrollView(
                child: Column(
                  children: [
                    // Top Section with Hero Image
                    Stack(
                      children: [
                        Container(
                          height: 400,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(
                                viewmodel.dashboard.value?.data?.bannerImage?.isNotEmpty == true
                                    ? '${AppUrls.imageurl}${viewmodel.dashboard.value?.data?.bannerImage?.first.bannerImage ?? ''}'
                                    : 'https://i.pinimg.com/1200x/66/cf/79/66cf7979a9db72bf4b78884c3f8238b8.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 60,
                          left: 0,
                          right: 0,
                          child: Column(
                            children: [
                              const Text(
                                'WELCOME TO YOUR GOLDEN FUTURE.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 48,
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                child: const Text(
                                  'JOIN NOW',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    GoldrateCard(),
                    SizedBox(height: 10.h),
                    CategoriesSections(),
                    FeaturedProducts(),
                  ],
                ),
              ),
      );
    });
  }

  /// 🔹 Shimmer Placeholder Widget
  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 400,
              width: double.infinity,
              color: Colors.white,
            ),
            SizedBox(height: 20.h),
            Container(
              height: 150,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(height: 20.h),
            Container(
              height: 110,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              color: Colors.white,
            ),
            SizedBox(height: 20.h),
            Container(
              height: 200,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
