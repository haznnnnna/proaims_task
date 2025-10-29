import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:proaims_task/feature/common/baseurl.dart';
import 'package:proaims_task/feature/homescreen/viewmodel.dart/dashboardviewmodel.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class GoldrateCard extends StatefulWidget {
  const GoldrateCard({super.key});

  @override
  State<GoldrateCard> createState() => _GoldrateCardState();
}

class _GoldrateCardState extends State<GoldrateCard> {
  final HomedashboardViewModel viewmodel = Get.put(HomedashboardViewModel());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        viewmodel.homeDashboard();
    },);
  
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (viewmodel.isLoading.value) {
        //  Shimmer effect while loading
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: SizedBox(
            width: 500,
            height: 150,
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Container(
                    color: Colors.black,
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(height: 28, width: 100, color: Colors.grey),
                        const SizedBox(height: 20),
                        Container(height: 20, width: 80, color: Colors.grey),
                        const SizedBox(height: 10),
                        Container(height: 20, width: 100, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Container(color: Colors.grey.shade400),
                ),
              ],
            ),
          ),
        );
      }

      final data = viewmodel.dashboard.value?.data;

      return SizedBox(
        width: 500,
        height: 150,
        child: Row(
          children: [
            // Left Section - Gold Rate Info
            Expanded(
              flex: 5,
              child: Container(
                color: Colors.black,
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CachedNetworkImage(
                          imageUrl:
                              'https://i.pinimg.com/736x/1d/b4/02/1db4027b21c0ed04e0e8cbea101c88a1.jpg',
                          height: 28,
                          placeholder: (context, url) => Shimmer.fromColors(
                            baseColor: Colors.grey.shade800,
                            highlightColor: Colors.grey.shade700,
                            child: Container(
                              height: 28,
                              width: 28,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gold Rate',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              '27 OCTOBER 2025',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildPriceCard(
                          '₹${data?.todayRate ?? '--'}',
                          '1 Gram',
                        ),
                        const SizedBox(width: 20),
                        _buildPriceCard(
                          '₹${data?.silverTodayRate ?? '--'}',
                          '8 Gram',
                        ),
                        const SizedBox(width: 10),
                        Row(
                          children: [
                            const Text(
                              '100',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              Icons.arrow_upward,
                              color: Colors.green.shade400,
                              size: 18,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Right Section - Image
            Expanded(
              flex: 3,
              child: Builder(
                builder: (context) {
                  final raw = viewmodel.dashboard.value?.data?.schemeImage?.isNotEmpty == true
                      ? viewmodel.dashboard.value?.data?.schemeImage?.first.bannerImage
                      : null;

                  final imageUrl = (raw == null || raw.isEmpty)
                      ? 'https://i.pinimg.com/1200x/66/cf/79/66cf7979a9db72bf4b78884c3f8238b8.jpg'
                      : (raw.startsWith('http')
                          ? raw
                          : (() {
                              String path = raw;
                              if (path.startsWith('/')) {
                                path = path.substring(1);
                              }
                              if (AppUrls.imageurl.endsWith('storage/') &&
                                  path.startsWith('storage/')) {
                                path = path.substring('storage/'.length);
                              }
                              return '${AppUrls.imageurl}$path';
                            })());

                  return CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    height: 150,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey.shade400,
                      highlightColor: Colors.grey.shade200,
                      child: Container(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }

  static Widget _buildPriceCard(String price, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          price,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
