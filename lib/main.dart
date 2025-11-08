import 'dart:ffi';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

        home: Scaffold(
          appBar: AppBar(
            title: Text('Profile'),
            backgroundColor: Colors.amber,
          ),
          body: SingleChildScrollView(child : Column(

            children: [
              Container(
                width: double.infinity,
                color: Colors.orange,
                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    CircleAvatar(
                      radius: 100,
                      backgroundImage: Image.asset('Images/Khaled.jpg').image , //add an image here
                    ),
                    SizedBox(height: 20,),
                    Text('User: Khaled2024', style: TextStyle(fontSize: 25),),
                    Text('Job : Developer', style: TextStyle(fontSize: 20),),
                    SizedBox(height: 20,),
                  ],
                ),
              ),
              Divider(),
              Container(
                color: Colors.amberAccent,
                  child: Column(
                    children: [
                      SizedBox(height: 10,),
                      Text('Personal Info', style: TextStyle(fontSize: 20)),
                      Divider(),

                      Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Name: khaled Ali', style: TextStyle(fontSize: 16)),
                          Text('Email: ha@gamil.com', style: TextStyle(fontSize: 16))
                        ],
                      )),

                      SizedBox(height: 10,),

                      Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Text('PHone: 774799653', style: TextStyle(fontSize: 16)),
                            Text('Sex: Male', style: TextStyle(fontSize: 16)),

                          ],
                      )),

                      SizedBox(height: 10,)
                    ],
                  ),
              ),
              
              SizedBox(height: 10,),

              Container(

                color: Colors.orangeAccent,
                child: Column(
                      children: [
                        SizedBox(height: 10,),
                        Text('Skills', style: TextStyle(fontSize: 20)),
                        Divider(),

                        Row(

                          children: [
                            Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('1- Programming with Dart language', style: TextStyle(fontSize: 16)),
                                Text('2- Leading group of poeple', style: TextStyle(fontSize: 16)),
                                Text('2- Design UI/UX with figma', style: TextStyle(fontSize: 16)),
                                Text('2- Problem solving', style: TextStyle(fontSize: 16)),
                                SizedBox(height: 10,)
                              ],
                            )

                            )],
                        ),
                      ],
                    ),

              ),
              SizedBox(height: 10,),

              Container(
                color: Colors.amberAccent,
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Scientific Qualilfications', style: TextStyle(fontSize: 20),),
                    Divider(),
                    Row(
                      children: [
                        Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('1- Bachelor of IT (B.It.)', style: TextStyle(fontSize: 16),),
                            Text('2- Diploma in Computer Skills', style: TextStyle(fontSize: 16),),
                            Text('2- Diploma in Computer Skills', style: TextStyle(fontSize: 16),),
                            SizedBox(height: 10),
                          ],
                        ),
                        )

                      ],
                    )

                  ],
                ),
              ),
              SizedBox(height: 10,),

              Container(
                color: Colors.orangeAccent,
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    Text('Hobbies', style: TextStyle(fontSize: 20),),
                    Divider(),
                    Row(
                      children: [
                        Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('1- Reading', style: TextStyle(fontSize: 16),),
                            Text('2- Swimming', style: TextStyle(fontSize: 16),),
                            Text('3- Playing football and chess', style: TextStyle(fontSize: 16),),
                            SizedBox(height: 10,)
                          ],
                        ),
                        )
                      ],
                    )

                  ],
                ),
              )
            ],
          ),)
          //backgroundColor: Colors.amberAccent ,
        ));

  }
}

