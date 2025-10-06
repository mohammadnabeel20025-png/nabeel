import 'package:crud_project/controllers/categorycontroller.dart';
// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class DisplayScreen extends StatelessWidget {
  final Categorycontroller controller = Get.put(Categorycontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Category")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller.categoryNameController,
              decoration: const InputDecoration(
                labelText: 'Enter Category Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.addCategory,
              child: const Text("Add Category"),
            ),
            const SizedBox(height: 20),
            Obx(() {
              if (controller.isLoading.value) {
                return const CircularProgressIndicator();
              }
              if (controller.userdata.isEmpty) {
                return const Text("No categories found");
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: controller.userdata.length,
                  itemBuilder: (context, index) {
                    // ignore: non_constant_identifier_names
                    final Category = controller.userdata[index];
                    return Card(
                      child: ListTile(
                        title: Text(Category['name'] ?? 'No Name'),
                      ),
                    );
                  },
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}
