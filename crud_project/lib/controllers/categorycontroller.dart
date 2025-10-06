import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Categorycontroller extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final TextEditingController categoryNameController = TextEditingController();
  var isLoading = false.obs;
  var userdata = <Map<String, dynamic>>[].obs;
  var userId = <DocumentSnapshot>[].obs;

  // @override
  Future<void> addCategory() async {
    final categoryName = categoryNameController.text.trim();

    if (categoryName.isEmpty) {
      Get.snackbar("Validation", "Category name cannot be empty");
      return;
    }
    try {
      final categoryRef = firestore.collection('categories').doc(categoryName);
      final categoryDoc = await categoryRef.get();

      if (!categoryDoc.exists) {
        await categoryRef.set({'name': categoryName});
        categoryNameController.clear();
        //fetchdata(); //refresh
        Get.snackbar("Success", "Category added successfully");
      } else {
        Get.snackbar("Notice", "Category already exists");
      }
    } catch (e) {
      log("Error creating category: $e");
      Get.snackbar("Error", "Failed to create category");
    }
  }

  //Fetch
  Future<void> fetchdata() async {
    try {
      final QuerySnapshot data = await firestore.collection("categories").get();
      if (data.docs.isNotEmpty) {
        List<Map<String, dynamic>> catlist = [];
        for (var doc in data.docs) {
          catlist.add(doc.data() as Map<String, dynamic>);
        }
        userdata.value = catlist;
        userId.value = data.docs;
      }
    } catch (e) {
      log(e.toString());
    }
  }
}
