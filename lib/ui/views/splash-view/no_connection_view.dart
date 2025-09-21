// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pluto_app/ui/shared/colors.dart';
// import 'package:pluto_app/ui/shared/custom_widgets/custom_button.dart';
// import 'package:pluto_app/ui/shared/utils.dart';
// import 'package:pluto_app/ui/views/splash-view/splash_controller.dart';

// class NoConnectionView extends GetView<SplashController> {
//   // final SplashController controller = Get.find<SplashController>();

//  const NoConnectionView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.blackColor,
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               'assets/images/pngs/no-internet.png',
//               width: screenWidth(1),
//               height: screenWidth(2),
//             ),
//             SizedBox(height: 20),
//             Text(
//               "No Internet Connection",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.whiteColor,
//               ),
//             ),
//             SizedBox(height: 20),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: screenWidth(10)),
//               child: CustomButton(
//                 buttonColor: AppColors.mainColor,
//                 onTap: () {
//                   controller.retryInternetCheck();
//                 },
//                 buttonText: 'Retry',
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
