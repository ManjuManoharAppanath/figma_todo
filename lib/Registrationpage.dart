import 'package:flutter/material.dart';
import 'package:todo_figma/Registrationpage.dart';
import 'loginpage.dart';

class RegistrationPage  extends StatefulWidget {
  const RegistrationPage({Key? key}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  TextEditingController _Email=TextEditingController();

  TextEditingController _Password=TextEditingController();

  @override
  Widget build(BuildContext context) {
 final double screenHeight=MediaQuery.of(context).size.height;
 final double screenWidth=MediaQuery.of(context).size.width;

 return Scaffold(
      body:
      Stack(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 300),
          child: Column( crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: screenHeight *0.2),

              const Text("Welcome to Onboard",textAlign: TextAlign.center,style: TextStyle(fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),),
              SizedBox(height: 8,),
              Text("lets help me to meet up your tasks.",style: TextStyle(fontSize: 15),textAlign: TextAlign.center,),
              SizedBox(height: 30),

              TextField(decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100),
                ),hintText: 'enter your fullname'
              ),
              ),

              SizedBox(height:20),
              TextField(controller: _Email,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100),
                  ),hintText: 'enter your email'
              ),
              ),
              SizedBox(height:20),
              TextField(controller: _Password,
                decoration: InputDecoration(label: Text('name'),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100),
                    ),hintText: 'enter your password'
                ),
              ),
              SizedBox(height: 20),
              TextField(controller: _Password,
                decoration: InputDecoration(label: Text('name'),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100),
                    ),hintText: 'confirm  password'
                ),
              ),
              SizedBox(height: 30,),
              ElevatedButton( onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>(LoginPage())
                ),
                );
              },
                style: ElevatedButton.styleFrom( backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(10),), elevation: 0,),
                child: const Text( 'Register',style: TextStyle( fontSize: 18, fontWeight: FontWeight.bold,
                  color: Colors.white,),
                ),
              ),
              SizedBox(height: 40,),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [ const Text("Already have an account?",style: TextStyle(fontSize: 14),),
                  TextButton(onPressed: (){},
                      style: TextButton.styleFrom(padding: EdgeInsets.zero,
                          minimumSize: Size.zero,tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                      child: const Text('Sign In',style: TextStyle(fontSize: 14),))
                ],)
            ],
          ),
        ),

        ],
      ),
    );
  }
}
