import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:proaims_task/feature/homescreen/viewmodel.dart/productsviewmodel.dart';
import 'package:proaims_task/feature/common/baseurl.dart';
import 'package:shimmer/shimmer.dart';

class FeaturedProducts extends StatefulWidget {
  const FeaturedProducts({super.key});

  @override
  State<FeaturedProducts> createState() => _FeaturedProductsState();
}

class _FeaturedProductsState extends State<FeaturedProducts> {
  final HomeProductsViewModel viewmodel = Get.put(HomeProductsViewModel());

  @override
  void initState() {
    super.initState();
    viewmodel.HomeProducts();
    
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (viewmodel.isLoading.value) {
        // Shimmer placeholder when loading
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 200,
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 4, // placeholder count
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  return Container(
                    width: MediaQuery.of(context).size.width * 0.42,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(8),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 12,
                                width: 80,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 6),
                              Container(
                                height: 10,
                                width: 120,
                                color: Colors.grey,
                              ),
                            ],
                          ),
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

      final items = viewmodel.Products.value?.data?.allProductList ?? [];

      return Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final item = items[index];
              final imageUrl = (item.productImage ?? '').startsWith('http')
                  ? (item.productImage ?? '')
                  : '${AppUrls.imageurl}${item.productImage ?? ''}';
              return SizedBox(
                width: MediaQuery.of(context).size.width * 0.42,
                child: _buildProductCard(
                  imageUrl,
                  item.productName ?? '-',
                  item.description ?? '',
                  '',
                ),
              );
            },
          ),
        ),
      );
    });
  }

  Widget _buildProductCard(
    String imageUrl,
    String title,
    String description,
    String discount,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (discount.isNotEmpty)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Text(
                    discount,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
