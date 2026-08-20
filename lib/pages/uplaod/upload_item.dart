import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:random_string/random_string.dart';
import 'package:recycle_app/services/shared_pref.dart';
import 'package:recycle_app/services/widget_support.dart';

class UploadItem extends StatefulWidget {
  final String category;
  final String id;
  const UploadItem({super.key, required this.category, required this.id});

  @override
  State<UploadItem> createState() => _UploadItemState();
}

class _UploadItemState extends State<UploadItem> {
  TextEditingController addresscontroller = TextEditingController();
  TextEditingController quantitycontroller = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  File? selectedImage;
  bool uploadInProgress = false;

  Future getImage() async {
    var image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage = File(image.path);
      setState(() {});
    }
  }

  Future<void> uploadItem() async {
    if (selectedImage != null &&
        addresscontroller.text != "" &&
        quantitycontroller.text != "") {
      setState(() {
        uploadInProgress = true;
      });

      String addId = randomAlphaNumeric(10);
      Reference firebaseStorageRef = FirebaseStorage.instance
          .ref()
          .child("blogImages")
          .child(addId);
      final UploadTask task = firebaseStorageRef.putFile(selectedImage!);

      var downloadUrl = await (await task).ref.getDownloadURL();
      String? id = await SharedpreferenceHelper().getUserId();
      String? name = await SharedpreferenceHelper().getUserName();
      String? userImage = await SharedpreferenceHelper().getUserImage();

      Map<String, dynamic> uploadMap = {
        "Image": downloadUrl,
        "Address": addresscontroller.text,
        "Quantity": quantitycontroller.text,
        "Category": widget.category,
        "Name": name,
        "UserImage": userImage,
        "Status": "Pending",
      };

      await FirebaseFirestore.instance
          .collection("Requests")
          .doc(addId)
          .set(uploadMap)
          .then((value) {
            setState(() {
              uploadInProgress = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.green,
                content: Text(
                  "Item Uploaded Successfully!",
                  style: TextStyle(fontSize: 20.0),
                ),
              ),
            );
            Navigator.pop(context);
          });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.orangeAccent,
          content: Text(
            "Please fill all the details and select an image",
            style: TextStyle(fontSize: 18.0),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: const EdgeInsets.only(top: 50.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(60),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(width: MediaQuery.of(context).size.width / 5.5),
                  Text("Upload Item", style: AppWidget.healinetextstyle(24)),
                ],
              ),
            ),
            const SizedBox(height: 20.0),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                decoration: const BoxDecoration(
                  color: Color(0xFFececf8),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30.0),
                      GestureDetector(
                        onTap: () {
                          getImage();
                        },
                        child: Center(
                          child: selectedImage == null
                              ? Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black26),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_outlined,
                                    size: 40,
                                    color: Colors.black54,
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.file(
                                    selectedImage!,
                                    height: 150,
                                    width: 150,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      Center(
                        child: Text(
                          "Category: ${widget.category}",
                          style: AppWidget.greentextstyle(20),
                        ),
                      ),
                      const SizedBox(height: 30.0),
                      Text(
                        "Enter your Address you want the item to be picked.",
                        style: AppWidget.normaltextstyle(16),
                      ),
                      const SizedBox(height: 10.0),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: addresscontroller,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter Address",
                            icon: Icon(Icons.location_on, color: Colors.green),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30.0),
                      Text(
                        "Enter the Quantity of item to be picked.",
                        style: AppWidget.normaltextstyle(16),
                      ),
                      const SizedBox(height: 10.0),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: quantitycontroller,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter Quantity",
                            icon: Icon(
                              Icons.shopping_basket,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 50.0),
                      GestureDetector(
                        onTap: () {
                          if (!uploadInProgress) {
                            uploadItem();
                          }
                        },
                        child: Center(
                          child: Container(
                            width: MediaQuery.of(context).size.width / 1.5,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: uploadInProgress
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text(
                                      "Upload",
                                      style: AppWidget.whitetextstyle(22),
                                    ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
