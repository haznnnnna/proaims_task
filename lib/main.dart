import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:proaims_task/feature/bottombar/bottombar.dart';
import 'package:proaims_task/feature/homescreen/view/homescreen.dart';
import 'package:proaims_task/feature/homescreen/viewmodel.dart/dashboardviewmodel.dart';
import 'package:proaims_task/feature/splshcreen/splashscreen.dart';



void main() {

  WidgetsFlutterBinding.ensureInitialized();


  Get.put(HomedashboardViewModel(), permanent: true);


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.orange,
          ),
          home: const BottomNavBar(), //  Start with splash screen
        );
      },
    );
  }
}
