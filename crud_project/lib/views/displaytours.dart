import 'package:adminpanel/controllers/tourController.dart';
import 'package:adminpanel/views/tour.dart';
import 'package:crud_project/controllers/tourcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DisplayCity extends StatelessWidget {
  const DisplayCity({super.key});

  @override
  Widget build(BuildContext context) {
    final con = Get.put(Tourcontroller());
    con.fetchdata();
    return Scaffold(
      body: Stack(
        children: [
          // Your grid view here
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Obx(() {
              return GridView.builder(
                itemCount: con.citiesdata.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  var city = con.citiesdata[index];
                  var cityId = con.city[index].id;
                  return Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(city['cityName'], style: TextStyle(fontSize: 16)),
                        SizedBox(
                          height: 15,
                        ),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                  onPressed: () async {
                                    final newName = await showDialog(
                                        context: context,
                                        builder: (context) {
                                          final nameController =
                                              TextEditingController(
                                                  text: city['cityName']);
                                          return AlertDialog(
                                            title: Text("Edit City"),
                                            content: TextField(
                                              controller: nameController,
                                            ),
                                            actions: [
                                              TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(context),
                                                  child: Text("Cancel")),
                                              TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(context,
                                                          nameController.text),
                                                  child: Text("Edit")),
                                            ],
                                          );
                                        });

                                    if (newName != null &&
                                        newName != city['cityName']) {
                                      await con.updateCity(cityId, newName);
                                    }
                                  },
                                  icon: Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  )),
                              SizedBox(
                                width: 3,
                              ),
                              IconButton(
                                  onPressed: () async {
                                    final confirmed = await showDialog<bool>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                              title: Text("Delete City"),
                                              content: Text(
                                                  "Are you sure you want to delete this city?"),
                                              actions: [
                                                TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(
                                                            context, false),
                                                    child: Text("Cancel")),
                                                TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(
                                                            context, true),
                                                    child: Text("Delete")),
                                              ],
                                            ));

                                    if (confirmed == true) {
                                      await con.deleteCity(cityId);
                                    }
                                  },
                                  icon: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  )),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                },
              );
            }),
          ),

          // Positioned widget for the button
          Positioned(
            top: 400, // Adjust the top position to make sure it's visible
            left: 320, // Adjust the left position for visibility
            child: Container(
              width: 50,
              height: 50,
              color: Colors.green.shade200,
              child: IconButton(
                onPressed: () {
                  Get.to(AddCityScreen());
                },
                icon: Icon(Icons.add, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
