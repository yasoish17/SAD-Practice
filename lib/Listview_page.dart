import 'package:flutter/material.dart';
import 'package:sad/Widgets/single_item_page.dart';

class ListviewPage extends StatelessWidget {
  const ListviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    var myItems = [
      {"img": "assets/images/cartoon.jpg", "title": "Tom and Jerry"},
    ];
    return Scaffold(
      appBar: AppBar(title: Text("ListviewPage"), backgroundColor: Colors.blue),
      //body: ListView.builder(
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: myItems.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SingleItemPage(
                    img: myItems[index]['img'],
                    title: myItems[index]['title']!,
                  ),
                ),
              );
            },
            child: Card(
              child: Row(
                children: [
                  Image.network(
                    myItems[index]['img']!,
                    height: 100,
                    width: 100,
                  ),
                  Text(myItems[index]['title']!),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
