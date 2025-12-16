import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: myBody()));
   
  }
  Widget myBody(){
  return ListView(
    scrollDirection: Axis. vertical,
    children:  List.generate(20, (index)=>item()),
  );
  }
Widget item() {
  return Container(
    padding: const EdgeInsets.all(10),
    margin: const EdgeInsets.all(10),
    height: 120,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black),
      borderRadius: BorderRadius.circular(10),
      color: Colors.white,
      
      image: const DecorationImage(
        image: AssetImage('assets/images/place1.png'), // ảnh background
        fit: BoxFit.cover, // phủ toàn bộ container
        opacity: 0.3, // giảm độ sáng để text đọc được
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Lập trình ứng dụng di động",
                  style: TextStyle(fontSize: 20, color: Colors.blue),
                ),
                Text("Nguyễn Dũng")
              ],
            ),
            const Text("50 sinh viên")
          ],
        ),
        IconButton(
          onPressed: () {
            print("hello");
          },
          icon: const Icon(Icons.more_horiz),
        )
      ],
    ),
  );
}

}