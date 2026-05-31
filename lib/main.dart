import 'package:flutter/material.dart';

void main() {
  runApp(const BusinessApp());
}

//Just a single screen that doesn't change, so should be Stateless
class BusinessApp extends StatelessWidget {
  const BusinessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //removing the debug banner so it isnt visible
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //Changed the color to black, didn't want an all white background
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text ('Business Card')
        ),
        body: Center(
          //This is the main body of the program, I set it to be one large column that contains the two main sections
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //First main section, has my image, name, and title. 
              //Played around with thing slike width and height and fonts to make it look better
              Column(
                children: [
                  Image.asset('assets/images/profile.jpg', width: 200, height:200),
                  Text("Isaiah Miranda", style: TextStyle(fontSize:25, color: Colors.white)), 
                  Text("Computer Science Student", style: TextStyle(fontSize:25, color: Colors.white)),
                  Text("California State University Long Beach", style: TextStyle(fontSize:25, color: Colors.white)),
                ],
              ),

              //SizedBox is used to create space between the two main sections
              //I could also have used padding I think, but this seemed simpler
              SizedBox(height:80),

              //Second main section, this one has my phone number and email
              Column(
                children: [
                  //Had to create a row to make the icon and the text appear side by side
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/phone.png', width: 25, height:25),
                      SizedBox(width:10),
                      Text("(562) 235-0193", style: TextStyle(fontSize:15, color: Colors.white))
                    ],
                  ),

                  //Another SizedBox for spacing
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
