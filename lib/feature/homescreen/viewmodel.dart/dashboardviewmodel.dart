import 'dart:developer';

import 'package:get/get.dart';
import 'package:proaims_task/data/api_service.dart';
import 'package:proaims_task/data/api_urls.dart';
import 'package:proaims_task/feature/common/snackbar.dart';
import 'package:proaims_task/feature/homescreen/model/dashboardmodel.dart';


class HomedashboardViewModel extends GetxController{
   RxBool isLoading = false.obs;
   var dashboard = Rx<DashboardModel?>(null);


 Future<void> homeDashboard() async {
    isLoading.value = true;
    try {
      final response = await ApiDio.call(
        endPoint: Apiurls.dashboard,
        method: Method.get,
        expectedStatusCode: 200,
      );

     if (response != null && response['data'] != null) {
  dashboard.value = DashboardModel.fromJson(response['data']);
  log('Dashboard parsed successfully: ${dashboard.value}');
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