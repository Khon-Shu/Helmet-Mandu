import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:helemet_mandu/admin/admin_home.dart';
import 'register_page.dart';
import 'package:helemet_mandu/home_page.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage>  with SingleTickerProviderStateMixin{
   late AnimationController controller;
   late Animation<double> animation;
   final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    bool _isloading = false;
    Future <void> loginUser()async{
      setState(() {
        _isloading = true;
      });
      try{
     final userdata = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(), 
        password: _passwordController.text.trim(),       
        );
        final uid = userdata.user!.uid;
        final userData = await FirebaseFirestore.instance.collection('users').where('uid', isEqualTo: uid).get();

        if(userData.docs.isEmpty){
              ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('User data not found.')),
  );
  return;
        }
        final authen = userData.docs.first.data();
        if(authen['type'] == 'admin'){
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const AdminPage())
            );
        }else{
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder:(context) => const Home_Page())
        );
        }
      }
      on FirebaseAuthException catch(e){
       String message;
    if (e.code == 'user-not-found') {
      message = 'No user found for that email.';
    } else if (e.code == 'wrong-password') {
      message = 'Wrong password provided.';
    } else {
      message = e.message ?? 'Login failed (${e.code})';
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Unexpected error: $e')),
    );
  }
  finally{
    setState(() {
      _isloading = false;

    });
  }
    }
    @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(vsync: this,duration: Duration(milliseconds: 2000));
    animation = Tween<double>(begin: 0,end: 1).animate(controller);
    controller.forward();
  }
    

    @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Login')
      ),
        body:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      FadeTransition(
                        opacity: animation,
                        child: Column(
                          children: [
                            Text('Welcome Back',
                            style:Theme.of(context).textTheme.titleMedium,
                            ),
                              const SizedBox(height: 20),
                      Image.asset('assets/image/logo/logo.png',
                        width: 110,
                        height: 110,
                      ),   
                          ],
                        ),
                      ),
                                      
                  const SizedBox(height: 20),
                  TextField(
                    controller: _emailController,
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
                    controller: _passwordController,
                    obscureText: true,
                      decoration: InputDecoration(
                        hintText: 'Enter Password',
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        ),
                      ),
                  
                  ),
                  const SizedBox(height: 20),
                  _isloading? 
                    const Center(child: CircularProgressIndicator()):
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                    ),
                    onPressed:()async
                  {
                     await loginUser();
                  }, 
                  child: Text('Log In',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white
                    )
                  )),
                  const SizedBox(height: 20),
                  Text('New To The Family?',
                  style: TextStyle(
                    fontSize: 20,
                  ),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => RegisterPage()));
                    },
                    child: Text('Register',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.red,
                  
                    ),
                    ),
                    ),
                    const SizedBox(height: 20)

                    ],
                  
                  ),
                  
                ),
              )
            ]
        )
    );
  }
}