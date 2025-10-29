import 'dart:developer';

import 'package:get/get.dart';
import 'package:proaims_task/data/api_service.dart';
import 'package:proaims_task/data/api_urls.dart';
import 'package:proaims_task/feature/common/snackbar.dart';
import 'package:proaims_task/feature/homescreen/model/categoriesmodel.dart';
import 'package:proaims_task/feature/homescreen/model/dashboardmodel.dart';


class Categoriesviewmodel extends GetxController{
   RxBool isLoading = false.obs;
   var categories = Rx<CategoriesModel?>(null);


 Future<void> Homecategories() async {
    isLoading.value = true;
    try {
      final response = await ApiDio.call(
        endPoint: Apiurls.categories,
        method: Method.get,
        expectedStatusCode: 200,
      );

     if (response != null && response['data'] != null) {
  categories.value = CategoriesModel.fromJson(response['data']);
  log('Dashboard parsed successfully: ${categories.value}');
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