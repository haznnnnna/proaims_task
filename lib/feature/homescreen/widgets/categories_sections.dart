import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:proaims_task/feature/homescreen/viewmodel.dart/categoriesviewmodel.dart';
import 'package:proaims_task/feature/common/baseurl.dart';
import 'package:shimmer/shimmer.dart';

class CategoriesSections extends StatefulWidget {
  const CategoriesSections({super.key});

  @override
  State<CategoriesSections> createState() => _CategoriesSectionsState();
}

class _CategoriesSectionsState extends State<CategoriesSections> {
  final Categoriesviewmodel viewmodel = Get.put(Categoriesviewmodel());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
         viewmodel.Homecategories(); // fetch categories
    },);
 
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (viewmodel.isLoading.value) {
        return _buildShimmer(); // shimmer while loading
      }

      final items = viewmodel.categories.value?.data?.categoryList ?? [];

      return Container(
        color: Colors.grey.shade100,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              final imageUrl = (item.categoryImage ?? '').startsWith('http')
                  ? (item.categoryImage ?? '')
                  : '${AppUrls.imageurl}${item.categoryImage ?? ''}';
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: _buildCategoryItem(imageUrl, item.category ?? ''),
              );
            },
          ),
        ),
      );
    });
  }

  ///  Actual Category Item Widget
  Widget _buildCategoryItem(String imageUrl, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(8),
          child: Image.network(imageUrl, fit: BoxFit.contain),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  ///  White shimmer placeholder while loading
  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.white,
      child: Container(
        color: Colors.grey.shade100,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5, // placeholder count
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 8,
                      color: Colors.white,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
