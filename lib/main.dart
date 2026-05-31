import 'package:flutter/material.dart';

void main() {
  runApp(const BusinessApp());
}

class BusinessApp extends StatelessWidget {
  const BusinessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text ('Business Card')
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Image.asset('assets/images/profile.jpg', width: 200, height:200),
                  Text("Isaiah Miranda", style: TextStyle(fontSize:25, color: Colors.white)), 
                  Text("Computer Science Student", style: TextStyle(fontSize:25, color: Colors.white)),
                  Text("California State University Long Beach", style: TextStyle(fontSize:25, color: Colors.white)),
                ],
              ),

              SizedBox(height:80),

              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/phone.png', width: 25, height:25),
                      SizedBox(width:10),
                      Text("(562) 235-0193", style: TextStyle(fontSize:15, color: Colors.white))
                    ],
                  ),
                  SizedBox(height:10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/email.png', width:25, height:25),
                      SizedBox(width:10),
                      Text("imiranda8186@gmail.com", style: TextStyle(fontSize:15, color: Colors.white))
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
