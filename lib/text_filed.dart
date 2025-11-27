
import 'package:flutter/material.dart';

class Textfild extends StatefulWidget {
  Textfild({super.key});

  @override
  State<Textfild> createState() => _TextfildState();
}

class _TextfildState extends State<Textfild> {
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  void _login(){
    setState(() {
      _controller2.text = _controller1.text;
    });
  }
  void _Navgitor(){

    Navigator.push(
        context,
        MaterialPageRoute(builder: (context)=>Page2(
            name: _controller1.text

        )));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Text Field'),
        backgroundColor: Colors.amber,

      ),
      body: Column(
        children: [
          SizedBox(height: 20,),
          TextField(
            decoration: InputDecoration(
                labelText: 'Enter your Name',
                hintText:'Khaled' ,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0)
                )
            ),
            controller: _controller1,
          ),

          SizedBox(height: 20,),
          TextField(
            decoration: InputDecoration(
                labelText: 'Name',
                //  hintText:'ahmed' ,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0)
                )
            ),
            controller: _controller2,
            readOnly: true,
          ),

          SizedBox(height: 30,),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white70,

              ),
              onPressed: (){

                _login();
              },

              child: Text('Submit', style: TextStyle(fontSize: 20),)),
          SizedBox(height: 20,),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white70,
              ),
              onPressed: (){
                _Navgitor();
              },
              child: Text('Navgitor', style: TextStyle(fontSize: 20),)),

        ],
      ),

    );

  }
}
//not
class Page2 extends StatelessWidget {
  final String name;
  Page2({super.key,
    required this.name
  });

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Second Page'),
        backgroundColor: Colors.black54,
      ),
      body: Center(
        child: Text(name, style: TextStyle(fontSize: 30,)),
      ),
    );
  }
}






