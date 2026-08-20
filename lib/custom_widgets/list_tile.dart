import 'package:flutter/material.dart';
import '../pages/uplaod/upload_item.dart';
import '../services/widget_support.dart';

class CategoryTile extends StatelessWidget {
  final String image;
  final String name;
  final String id;

  const CategoryTile({
    super.key,
    required this.image,
    required this.name,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UploadItem(
                category: name,
                id: id,
              ),
            ),
          );
        },
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: const Color(0xFFececf8),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.black45, width: 2.0)),
              child: Image.asset(
                image,
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              height: 5.0,
            ),
            Text(
              name,
              style: AppWidget.normaltextstyle(20),
            ),
          ],
        ),
      ),
    );
  }
}
