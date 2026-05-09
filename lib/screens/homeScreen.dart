import 'package:assignment_8/components/my_app_bar.dart';
import 'package:assignment_8/status/status.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        icon: Icons.add,
        title: "Instagram",
        icon2: Icons.favorite_border,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Status(
                    belowText: "Your Story",
                    imgurl:
                        'https://images.unsplash.com/photo-1777342767198-6e42b5f61299?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  ),
                  Status(
                    belowText: "Aliya",
                    imgurl:
                        'https://plus.unsplash.com/premium_photo-1683910767532-3a25b821f7ae?q=80&w=808&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    //         ),
                  ),
                  Status(
                    belowText: "Ammar",
                    imgurl:
                        'https://images.unsplash.com/photo-1777342767198-6e42b5f61299?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  ),
                  Status(
                    belowText: "Ali",
                    imgurl:
                        'https://plus.unsplash.com/premium_photo-1683910767532-3a25b821f7ae?q=80&w=808&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  ),
                  Status(
                    belowText: "Alizah",
                    imgurl:
                        'https://plus.unsplash.com/premium_photo-1683910767532-3a25b821f7ae?q=80&w=808&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              horizontalTitleGap: 10,
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://images.unsplash.com/photo-1775019062004-6e1ca1e15d23?q=80&w=464&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                ),
              ),
              title: Text(
                "Allen",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: Icon(Icons.more_vert),
            ),
            Image.network(
              "https://images.unsplash.com/photo-1729972403656-f94b4c8e4fa8?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
              width: double.infinity,
              height: 500,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
