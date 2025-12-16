import 'package:flutter/material.dart';

void main() {
  runApp(const MyPlace());
}

class MyPlace extends StatelessWidget {
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(children: [block1(), 
        block2(), 
        const Divider(thickness: 1, indent: 20, endIndent: 20),
        block3(), 
        const Divider(thickness: 1, indent: 20, endIndent: 20),block4()]),
      ),
    );
  }

  const MyPlace({super.key});
  Widget block1() {
    var src = "https://images.unsplash.com/photo-1528041119984-da3a9f8d04d1?q=80&w=2009&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";

    return Image.network(src);
  }

  Widget block2() {
    var title = "Disneyland";
    var subtitle = "Disney, China";
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(subtitle, style: TextStyle(color: Colors.teal)),
            ],
          ),

          Row(
            children: const [
              Icon(Icons.star, color: Colors.red),
              SizedBox(width: 5),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    Widget buildButton(IconData icon, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blue),
          SizedBox(height: 5),
          Text(label, style: TextStyle(color: Colors.blue)),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildButton(Icons.call, 'CALL'),
          buildButton(Icons.near_me, 'ROUTE'),
          buildButton(Icons.share, 'SHARE'),
        ],
      ),
    );
  }

  Widget block4() {
    var data = "Disneyland là công viên giải trí đầu tiên thuộc Công ty Walt Disney được xây dựng dựa trên hai công viên giải trí tại Disneyland Resort ở Anaheim, California và khai trương vào ngày 17 tháng 7 năm 1955 bởi Walt Disney. Walt Disney đã đưa ra khái niệm về Disneyland sau khi đến thăm các công viên giải trí khác nhau với các con gái của ông trong những năm 1930 và 1940. Ban đầu ông đã hình dung việc xây dựng một điểm thu hút khách du lịch liền kề với các studio của mình ở Burbank với mục đích giải trí cho những người hâm mộ đến thăm. ";
    return Padding(padding: const EdgeInsets.all(20.0), child: Text(data));
  }
}