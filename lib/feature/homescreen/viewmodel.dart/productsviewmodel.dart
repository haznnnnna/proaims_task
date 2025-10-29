import 'dart:developer';

import 'package:get/get.dart';
import 'package:proaims_task/data/api_service.dart';
import 'package:proaims_task/data/api_urls.dart';
import 'package:proaims_task/feature/common/snackbar.dart';
import 'package:proaims_task/feature/homescreen/model/dashboardmodel.dart';
import 'package:proaims_task/feature/homescreen/model/productsmodel.dart';


class HomeProductsViewModel extends GetxController{
   RxBool isLoading = false.obs;
   var Products = Rx<ProductsModel?>(null);


 Future<void> HomeProducts() async {
    isLoading.value = true;
    try {
      final response = await ApiDio.call(
        endPoint: Apiurls.products,
        method: Method.get,
        expectedStatusCode: 200,
      );

     if (response != null && response['data'] != null) {
  Products.value = ProductsModel.fromJson(response['data']);
  log('products parsed successfully: ${Products.value}');
} else {
  commonSnackBar(message: 'Failed to get dashboard data');
}
    } catch (e) {
   log('home dashboard error:$e');

      commonSnackBar(message: 'An error occurred: $e');
    } finally {
      isLoading.value = false;
    }
  }

}