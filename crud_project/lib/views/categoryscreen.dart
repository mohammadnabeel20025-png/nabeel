import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:crud_project/controllers/categorycontroller.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final con = Get.put(Categorycontroller());
    return Scaffold(
      appBar: AppBar(title: const Text("ADD CATEGORY")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const Text("Add Category"),
            const SizedBox(height: 50),
            TextField(
              controller: con.categoryNameController,
              decoration:
                  const InputDecoration(hintText: "Enter Category Name"),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
                onPressed: () {
                  con.addCategory();
                },
                child: const Text("Add"))
          ],
        ),
      ),
    );
  }
}
