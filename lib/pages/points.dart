import 'package:flutter/material.dart';
import 'package:recycle_app/auth/services/database.dart';
import 'package:recycle_app/services/constant.dart';
import 'package:recycle_app/services/shared_pref.dart';
import 'package:recycle_app/services/widget_support.dart';

class Points extends StatefulWidget {
  const Points({super.key});

  @override
  State<Points> createState() => _PointsState();
}

class _PointsState extends State<Points> {
  TextEditingController pointcontroller = TextEditingController();
  TextEditingController upicontroller = TextEditingController();

  String? id, points, name;

  getthesharedpref() async {
    id = await SharedpreferenceHelper().getUserId();
    name = await SharedpreferenceHelper().getUserName();
    if (id != null) {
      points = await DatabaseMethods().getUserPoints(id!);
    }
    setState(() {});
  }

  @override
  void initState() {
    getthesharedpref();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: const EdgeInsets.only(top: 40.0),
        child: Column(
          children: [
            Center(
              child: Text("Points Page", style: AppWidget.healinetextstyle(20)),
            ),
            const SizedBox(height: 20.0),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                  color: Color(0xFFececf8),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 30.0),
                    Container(
                      margin: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: Material(
                        elevation: 3.0,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 10.0),
                              Image.asset(
                                AppImages.coin,
                                height: 70,
                                width: 70,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(width: 30.0),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Points Earned",
                                    style: AppWidget.normaltextstyle(20),
                                  ),
                                  Text(
                                    points ?? "0",
                                    style: AppWidget.greentextstyle(30.0),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40.0),
                    GestureDetector(
                      onTap: () {
                        openDialog();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        margin: const EdgeInsets.symmetric(horizontal: 20.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            color: const Color(0xFF2e7d32),
                            borderRadius: BorderRadius.circular(10)),
                        child: const Center(
                          child: Text(
                            "Reedem Points",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 22.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future openDialog() => showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: SingleChildScrollView(
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(Icons.cancel)),
                      const SizedBox(width: 10.0),
                      Text(
                        "Reedem Points",
                        style: AppWidget.greentextstyle(20.0),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                  Text("Add Points", style: AppWidget.normaltextstyle(18.0)),
                  const SizedBox(height: 10.0),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black38, width: 2.0),
                        borderRadius: BorderRadius.circular(10)),
                    child: TextField(
                      controller: pointcontroller,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          border: InputBorder.none, hintText: "Enter Points"),
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  Text("Add UPI Id", style: AppWidget.normaltextstyle(18.0)),
                  const SizedBox(height: 10.0),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black38, width: 2.0),
                        borderRadius: BorderRadius.circular(10)),
                    child: TextField(
                      controller: upicontroller,
                      decoration: const InputDecoration(
                          border: InputBorder.none, hintText: "Enter UPI"),
                    ),
                  ),
                  const SizedBox(height: 30.0),
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        if (pointcontroller.text != "" && upicontroller.text != "") {
                          Map<String, dynamic> redeemMap = {
                            "Points": pointcontroller.text,
                            "UPI": upicontroller.text,
                            "Name": name,
                            "UserId": id,
                            "Status": "Pending"
                          };
                          await DatabaseMethods().addRedeemRequest(redeemMap);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                              content: Text("Redeem Request Sent!")));
                        }
                      },
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: const Color(0xFF008080),
                            borderRadius: BorderRadius.circular(10)),
                        child: const Center(
                          child: Text(
                            "Add",
                            style: TextStyle(
                                color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      );
}
