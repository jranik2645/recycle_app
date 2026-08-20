import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  Future addUserInfo(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection('users')
        .doc(id)
        .set(userInfoMap);
  }

  Future<String> getUserPoints(String docId) async {
    try {
      DocumentSnapshot docSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(docId)
          .get();

      if (docSnapshot.exists) {
        // Get 'Points' field as String (convert if it's int)
        var data = docSnapshot.data() as Map<String, dynamic>;
        var points = data['Points'];
        return points.toString();
      } else {
        return 'No document';
      }
    } catch (e) {
      print('Error: $e');
      return 'Error';
    }
  }

  Stream<QuerySnapshot> getPendingRequests(String name) {
    return FirebaseFirestore.instance
        .collection("Requests")
        .where("Name", isEqualTo: name)
        .where("Status", isEqualTo: "Pending")
        .snapshots();
  }

  Future addRedeemRequest(Map<String, dynamic> redeemMap) async {
    return await FirebaseFirestore.instance
        .collection("RedeemRequests")
        .add(redeemMap);
  }
}
