import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:success/controller.dart';

// class LoginScreen extends StatelessWidget {
//   final email = TextEditingController();
//   final password = TextEditingController();
//   final Controller controller = Get.put(Controller());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Login")),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             TextField(
//               controller: email,
//               decoration: const InputDecoration(labelText: "Email"),
//             ),
//             TextField(
//               controller: password,
//               decoration: const InputDecoration(labelText: "Password"),
//               obscureText: true,
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 // controller.login(email.text, password.text);
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => HomeScreens(),
//                   ),
//                 );
//               },
//               child: const Text("Login"),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => RegisterScreen(),
//                   ),
//                 );
//               },
//               child: const Text("Create New Account"),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

class HomePage1 extends StatefulWidget {
  const HomePage1({super.key});

  @override
  State<HomePage1> createState() => _HomePage1State();
}

class _HomePage1State extends State<HomePage1> {
  final Controller controller = Get.put(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller.controllername,
            decoration: const InputDecoration(
              hintText: 'Name',

              // When not focused
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey, width: 1),
              ),

              // When focused (cursor inside)
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey, width: 2),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          TextField(
            controller: controller.controllernamelast,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Last Name',
            ),
          ),
          ElevatedButton(
            onPressed: () {
              controller.create(
                controller.controllername.text,
                controller.controllernamelast.text,
              );
            },
            child: Text(
              'Go',
            ),
          ),
        ],
      ),
    );
  }
}
