// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:success/controller.dart';


// class HomeScreens extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final auth = Get.find<Controller>();

//     return Scaffold(
//       appBar: AppBar(title: Text("Home")),
//       body: Center(
//         child: Obx(
//           () => Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text("Logged Email: ${auth.eamilValue.value}", style: TextStyle(fontSize: 20)),
//               SizedBox(height: 10),
//               Text("Logged Password: ${auth.passWordValue.value}", style: TextStyle(fontSize: 20)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
