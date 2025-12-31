import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final firstname = TextEditingController();
    final lastname = TextEditingController();
    final email = TextEditingController();
    final password = TextEditingController();

  @override
  void dispose() {
   firstname.dispose();
   lastname.dispose();
   email.dispose();
   password.dispose();
    super.dispose();
  }

  Future <void> registerUser() async{
    try{
    final userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email.text.trim(),
      password: password.text.trim());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('User Created Succesfully')));
  
    }
    on FirebaseAuthException catch (e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
     
    }
  }
  Future <void> userInfo()async{
    try{
    final user = await FirebaseFirestore.instance.collection("users").add(
      {
          "firstname": firstname.text,
          "lastname": lastname.text,
          "email": email.text,
          "type": "user",
          "uid": FirebaseAuth.instance.currentUser?.uid
      }
      
    );
    print(user.id);
    }
    catch(e){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }

  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Register Page'),
      ),
      body: 
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.all(20),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 2),
                    borderRadius: BorderRadius.circular(30)
                  ),
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Text('Welcome To The Family',
                      style:Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 20),
                      Image.asset('assets/image/logo/logo.png',
                        width: 110,
                        height: 110,
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: firstname,
                          decoration: InputDecoration(
                            hintText: 'Enter First Name',
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)
                            ),
                          ),
                      
                      ),
                      const SizedBox(height: 20,),
                      TextField(
                        controller: lastname,
                      decoration: InputDecoration(
                        hintText: 'Enter Second Name',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        ),
                      ),
                  
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: email,
                      decoration: InputDecoration(
                        hintText: 'Enter Email',
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        ),
                      ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    obscureText: true,
                    controller: password,
                      decoration: InputDecoration(
                        hintText: 'Enter Password',
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        ),
                      ),
                  
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                    ),
                    onPressed:() async
                  {
                    await registerUser();
                    await userInfo();
                    
                  }, 
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 1500),
                    child: Text('Register',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white
                    )
                  ))),
                  const SizedBox(height: 20),
                  Text('Register Through:'),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(FontAwesomeIcons.google),
                      SizedBox(width: 20),
                      Icon(FontAwesomeIcons.facebook),
                      SizedBox(width: 20),
                      Icon(FontAwesomeIcons.twitter),
                      SizedBox(width: 20),
                      Icon(FontAwesomeIcons.phone),

                    ],
                    
                  ),
                  SizedBox(height: 20)
                    ],
                  
                  ),
                  
                ),
              )
            ]
          )
    );
  }
}