import 'dart:async';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:success/model.dart';

class Controller extends GetxController {
  RxBool isLoading = false.obs;
  RxList<GettingDataModel> dataList = <GettingDataModel>[].obs;

  Future<void> getDataAPI() async {
    try {
      isLoading.value = true;
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List decode = jsonDecode(response.body);
        dataList.value = decode.map((e) => GettingDataModel.fromJson(e)).toList();
      }
    } catch (e) {
      print('exception${e}');
    } finally {
      isLoading.value = false;
    }
  }

  final TextEditingController controllername = TextEditingController();
  final TextEditingController controllernamelast = TextEditingController();
  Future<void> create(String desValue, String title) async {
    try {
      final url = Uri.parse('https://api.freeapi.app/api/v1/todos/');
      final resposnse = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(
          {
            "description": desValue,
            "title": title,
          },
        ),
      );
      if (resposnse.statusCode == 201) {
        print("Success: ${resposnse.body}");
      } else {
        print("Error: ${resposnse.statusCode} - ${resposnse.body}");
      }
    } catch (e) {
      print(
        'object${e}',
      );
    }
  }

  RxString eamilValue = ''.obs;
  RxString passWordValue = ''.obs;
  void triggerFunction(String email, String passWord) {
    eamilValue.value = email;
    passWordValue.value = passWord;
  }

  FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> register(String email, String password) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.snackbar("Success", "Account Created");
      Get.offAllNamed("/home");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // Login
  Future<void> login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.snackbar("Success", "Login Successful");
      Get.offAllNamed("/home");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  @override
  void onInit() {
    super.onInit();
    getDataAPI();
  }
}
