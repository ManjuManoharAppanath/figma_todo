import 'package:flutter/material.dart';
import 'Registrationpage.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp  extends StatelessWidget {
  const TodoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Todo app',
theme: ThemeData(
primarySwatch: Colors.teal,
primaryColor: const  Color(0xFF4ACBCD),
),
      home: const Homescreen(),
);
  }
}
class Homescreen  extends StatelessWidget {
  const Homescreen({Key? key}) : super(key: key);

  static const Color primaryTeal = Color(0xFF4ACBCD);
  static const Color lightTeal = Color(0xFFC0E0E0);

  @override
  Widget build(BuildContext context) {

    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [Positioned(
          top:-screenHeight * 0.1,
          left:-screenWidth*0.2,
          child:Container(
            width: screenWidth*0.5,
            height: screenHeight*0.5,
            decoration: const BoxDecoration(color: lightTeal,shape: BoxShape.circle),
          ),
        ),
          Positioned(
            top: -screenHeight*0.0,
            left: -screenWidth*0.1,
            child:Container(
              width: screenWidth*0.25,
              height: screenHeight*0.25,
              decoration: const BoxDecoration(color: lightTeal,shape: BoxShape.circle),
            ),
          ),
             Padding(
               padding: EdgeInsets.symmetric(horizontal: 24.0),
               child: Column(crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 SizedBox(height: screenHeight*0.25,
                 ),
               Container( height: screenHeight * 0.10,
                 width: screenWidth * 0.8,
                 decoration: BoxDecoration( color: Colors.white,),
               child: Center(child: Icon(Icons.assignment,size: 100,color: Colors.grey.shade300,),
               ),
               ),
                 const SizedBox(height: 50,),
                 const Text('gets things with TODs',
                 textAlign: TextAlign.center,
                 style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold, color: Colors.black87,),
                 ),
                 const SizedBox(height: 15),
                 const Text( 'Lorem ipsum dolor sit amet consectetur. '
                     'Eget sit nec et euismod. Consequat urna quam felis interdum quisque.'
                     ' Malesuada adipiscing tristique ut eget sed.',
                   textAlign: TextAlign.center,
                   style: TextStyle( fontSize: 16,
                     color: Colors.grey, height: 1.5, ),
    ),
               const Spacer(),
               Padding( padding: const EdgeInsets.only(bottom: 40.0),
    child: SizedBox( width: double.infinity,
                   height: 55,
                   child: ElevatedButton( onPressed: (
                       
                       ) { Navigator.push(context, MaterialPageRoute(builder:
                       (context)=>RegistrationPage()
                   ),
                   );
                     },
    style: ElevatedButton.styleFrom( backgroundColor: primaryTeal,
    shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(10),), elevation: 0,),
    child: const Text( 'Get Started', style: TextStyle( fontSize: 18, fontWeight: FontWeight.bold,
                     color: Colors.white,),
    ),
                   ),
    ),
               ),
               ],
               ),
  ),
        ],
      )
    );
  }
}
