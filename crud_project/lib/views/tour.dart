import 'package:adminpanel/controllers/tourController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddCityScreen extends StatelessWidget {
  const AddCityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final con = Get.put(CitiesController());
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
            child: Center(
              child: Column(
                children: [
                  Text(
                    "Add City",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  MyInputs(
                    email: con.citynameController,
                    text: "Enter city name...",
                    suffIcon: Icon(Icons.location_city),
                  ),
                  SizedBox(
                    height: 15,
                  ),

                  InkWell(
                      onTap: () {
                        con.addCity();
                        print("button clicked");
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(50)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: Text(
                              "Add",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 20),
                            ),
                          ),
                        ),
                      )),
                  SizedBox(
                    height: 12,
                  ),

                  // ElevatedButton(
                  //     onPressed: () {
                  //       Get.to(Displaytour());
                  //     },
                  //     child: Text("displaytour"))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyInputs extends StatelessWidget {
  final String text;
  final Icon suffIcon;
  final TextEditingController email;
  const MyInputs(
      {super.key,
      required this.text,
      required this.suffIcon,
      required this.email});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: email,
      decoration: InputDecoration(
          suffixIcon: suffIcon,
          border:
              OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
          hintText: text),
    );
  }
}
