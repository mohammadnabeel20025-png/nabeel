import 'dart:developer';
import 'package:adminpanel/views/Displaytour.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Tourcontroller extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final TextEditingController citynameController = TextEditingController();
  var citiesdata = <Map<String, dynamic>>[].obs;
  var city = <DocumentSnapshot>[].obs;

  Future<void> addCity() async {
    try {
      DocumentReference CityRef = firestore.collection('Cities').doc();
      DocumentSnapshot CityDoc = await CityRef.get();

      if (!CityDoc.exists) {
        await CityRef.set({'cityName': citynameController.text.trim()});
        log("City inserted successfully!!");
      } else {
        log("City already exists!!");
      }

      Get.to(() => DisplayCity());
    } catch (e) {
      log(e.toString());
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchdata();
  }

  Future<void> fetchdata() async {
    try {
      final QuerySnapshot data = await firestore.collection('Cities').get();
      if (data.docs.isNotEmpty) {
        List<Map<String, dynamic>> citylist = [];

        for (var doc in data.docs) {
          citylist.add(doc.data() as Map<String, dynamic>);
        }

        citiesdata.value = citylist;
        city.value = data.docs;
      }
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> updateCity(String docId, String newCityName) async {
    try {
      await firestore
          .collection('Cities')
          .doc(docId)
          .update({'cityName': newCityName});
      fetchdata();
      Get.snackbar("Success", "City updated successfully!!");
    } catch (e) {
      log("Error in updation $e");
    }
  }

  Future<void> deleteCity(String docId) async {
    try {
      await firestore.collection('Cities').doc(docId).delete();
      fetchdata();
      Get.snackbar("Success", "City deleted Successfully!!");
    } catch (e) {
      log("Error in deletion $e");
    }
  }
}
