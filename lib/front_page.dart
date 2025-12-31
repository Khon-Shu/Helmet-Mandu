import 'package:flutter/material.dart';
import 'package:helemet_mandu/home_page.dart';
import 'package:helemet_mandu/home_page_product/login_page.dart';

class FrontPage extends StatefulWidget {
  const FrontPage({super.key});

  @override
  State<FrontPage> createState() => _FrontPageState();
}

class _FrontPageState extends State<FrontPage> with SingleTickerProviderStateMixin {
  late Animation<double> animation;
  late AnimationController  controller;
  late Animation<double> scaleanimation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(vsync: this, duration: Duration(milliseconds: 1800));
    animation = Tween<double>(begin: 0,end: 1).animate(controller);
   scaleanimation = Tween<double>(begin: 0, end: 1).animate(controller);
    controller.forward();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/image/logo/helmet.jpg'),
            fit: BoxFit.cover,
            ),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipPath(
                  clipper: CurveClipper(),
                  child: Container(
                      height: 480,
                      color: Theme.of(context).colorScheme.primary,
            
                  ),
            
                  
                ),
                Positioned(
                  bottom: 120,
                  left:50,
                  right: 50,
                  child:
                    FadeTransition(
                      opacity: animation ,
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 70,
                            backgroundColor: Colors.white,
                            child: Image.asset('assets/image/logo/logo.png',
                              width: 120,
                              height: 100,
                            ),
                          ),
                          SizedBox(height: 20),
                          Text('Welcome To Helmet\'s',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25
                          ),
                          ),
                          Center(
                            child: Text('Nepal',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25
                            ),
                            ),
                          )
                      
                        ],
                      ),
                    ),  
                )
              ]
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: Align(
                alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const LoginPage()));
                },
                child: ScaleTransition(
                  scale:scaleanimation,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(40))
                    ),
                    height: 60,
                    width: 270,
                    
                      child: Center(child:
                       Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: [
                            SizedBox(width: 10),
                            Text(
                              'Login To Get Started ',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18
                            ),
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_circle_right_outlined,
                              color: Colors.white,
                              size: 25,
                              )
                          ],
                        ),
                      )
                      ),
                    ),
                ),
              ),
              ),
            )
          ],
        ),
         
      )

    );
  }
}

class CurveClipper extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
      size.width/2, size.height, size.width,size.height-50);
      path.lineTo(size.width, 0);
      path.close();
      return path;

  }
   @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
