import 'package:flutter/material.dart';
import 'package:profile_dashboard/screens/profile_dash.dart';

//import
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        
        body: Container(
          width: double.infinity,
        
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                  Color(0xFFFFB871),
                   Color(0xFFFF6A6D),
                ],
              ),
              
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: Image.asset('icons/profile.png', fit: BoxFit.cover),
                  ),
                ),
                SizedBox(height: 40),
                Text(
                  'Welcome to smart Houses',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'find your dream home easily and quickly',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                    
                  ),
                ),
                SizedBox(height: 70),
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding:
                        EdgeInsets.symmetric(horizontal: 120, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text('Get Started' ,
                      style: TextStyle(
                        color: Color(0xFFFF4A88),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      )),
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => ProfileDash(),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        );
  
  }
}
