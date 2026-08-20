import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:recycle_app/auth/services/database.dart';
import 'package:recycle_app/services/constant.dart';
import 'package:recycle_app/services/shared_pref.dart';
import 'package:recycle_app/services/widget_support.dart';

import '../../custom_widgets/list_tile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? id, name, userImage;
  Stream? requestStream;

  getthesharedpref() async {
    id = await SharedpreferenceHelper().getUserId();
    name = await SharedpreferenceHelper().getUserName();
    userImage = await SharedpreferenceHelper().getUserImage();
    if (name != null) {
      requestStream = DatabaseMethods().getPendingRequests(name!);
    }
    setState(() {});
  }

  @override
  void initState() {
    getthesharedpref();
    super.initState();
  }

  Widget allRequests() {
    return StreamBuilder(
        stream: requestStream,
        builder: (context, AsyncSnapshot snapshot) {
          return snapshot.hasData
              ? ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: snapshot.data.docs.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    DocumentSnapshot ds = snapshot.data.docs[index];
                    return Container(
                      margin:
                          const EdgeInsets.only(bottom: 20, left: 20, right: 20),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black45, width: 2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 20),
                              const Icon(Icons.location_on,
                                  color: Colors.green, size: 30),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  ds["Address"],
                                  style: AppWidget.normaltextstyle(18.0),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const Divider(),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                ds["Image"],
                                height: 130,
                                width: 130,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(Icons.image_not_supported,
                                      size: 130);
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.layers,
                                  color: Colors.green, size: 30.0),
                              const SizedBox(width: 10.0),
                              Text(ds["Quantity"],
                                  style: AppWidget.normaltextstyle(24.0)),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                        ],
                      ),
                    );
                  })
              : const Center(child: CircularProgressIndicator());
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const SizedBox(width: 15),
                  Image.asset(
                    AppImages.wave,
                    height: 40,
                    width: 40,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                              text: "Hello ",
                              style: AppWidget.healinetextstyle(26)),
                          TextSpan(
                              text: name ?? "",
                              style: AppWidget.greentextstyle(25)),
                        ],
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: userImage != null && userImage != ""
                          ? Image.network(
                              userImage!,
                              fit: BoxFit.cover,
                              height: 50,
                              width: 50,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  AppImages.boy,
                                  fit: BoxFit.cover,
                                  height: 50,
                                  width: 50,
                                );
                              },
                            )
                          : Image.asset(
                              AppImages.boy,
                              fit: BoxFit.cover,
                              height: 50,
                              width: 50,
                            ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30.0),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Image.asset(AppImages.home),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  "Categories",
                  style: AppWidget.healinetextstyle(26.0),
                ),
              ),
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryTile(
                      image: AppImages.plastic,
                      name: "Plastic",
                      id: "1",
                    ),
                    SizedBox(width: 20.0),
                    CategoryTile(
                      image: AppImages.paper,
                      name: "Paper",
                      id: "2",
                    ),
                    SizedBox(width: 20.0),
                    CategoryTile(
                      image: AppImages.battery,
                      name: "Battery",
                      id: "3",
                    ),
                    SizedBox(width: 20.0),
                    CategoryTile(
                      image: AppImages.glass,
                      name: "Glass",
                      id: "4",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  'Pending Request',
                  style: AppWidget.healinetextstyle(20),
                ),
              ),
              const SizedBox(height: 20),
              allRequests(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
