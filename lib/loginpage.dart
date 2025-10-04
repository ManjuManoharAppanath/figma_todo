import 'package:flutter/material.dart';
import 'package:todo_figma/Registrationpage.dart';
import 'package:todo_figma/main.dart';
import 'package:todo_figma/profile.dart';

class LoginPage  extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController _Email=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 300,),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [Text('welcome back',
            style: TextStyle(fontSize: 20,color: Colors.black,
                fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
          SizedBox(height: 10,),
            Container(height: 150,width: 200,
                child: Image.asset('images/com.jpeg',),),
         SizedBox(height: 30),

            TextField(decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100),
                ),hintText: 'enter your email'
            ),
            ),

            SizedBox(height:20),
            TextField(controller: _Email,
              decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(100),
                  ),hintText: 'enter password'
              ),
            ),
            SizedBox(height: 20,),
            TextButton(onPressed: (){},
                style:TextButton.styleFrom(padding: EdgeInsets.zero,minimumSize:
                Size.zero,tapTargetSize: MaterialTapTargetSize.shrinkWrap),
            child: const Text('Forgot password?',style: TextStyle(fontSize: 14),),
          ),
            SizedBox(height: 20,),
           
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>(Profile()),),
              );
            }, 
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10),),elevation: 0),
                child: const Text('Login',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),) ),
            
            SizedBox(height: 40,),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [ const Text("don't have an account?",style: TextStyle(fontSize: 14),),
                TextButton(onPressed: (){},
                    style: TextButton.styleFrom(padding: EdgeInsets.zero,
                        minimumSize: Size.zero,tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    child: const Text('Sign up',style: TextStyle(fontSize: 14),))
              ],)
          ],
          ),
        )
      ],),
    );
  }
}
