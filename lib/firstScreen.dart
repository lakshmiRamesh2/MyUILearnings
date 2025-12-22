import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Container(child: Image.asset(
            //   'assets/img.png',
            //
            //
            // )),




          Text(
            "Log in or Sign up",
            style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold ),
          ),




            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  //
                  hintText: 'Email',
                  //
                  // Use OutlineInputBorder for an all-around border
                  border: OutlineInputBorder(
                    //
                    borderRadius: BorderRadius.circular(12.0), //
                  ),
                  filled: true,
                  // Enable background color
                  fillColor: Colors.white70,
                  // Set background color
                  // Customize the border when the field is focused
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0), //
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  // Customize the border when the field is enabled (unfocused)
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 1.0), //
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: () {},  style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48.h),backgroundColor: Colors.grey
              ), child: Expanded(child: Text("Continue",style:TextStyle(color: Colors.white),))),
            ),

            Text("or",style: TextStyle()),

            outline("Continue with google"),
            outline("Continue with Apple"),
            outline("Continue with Facebook"),

            GestureDetector(child: Text("Need help Signing In ?",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue,fontSize: 14.sp),)),



        Padding(
          padding: const EdgeInsets.all(32.0),
          child: Text.rich(
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            TextSpan(
              style: TextStyle(fontSize: 8.sp, color: Colors.black),
              children: [
                TextSpan(text: 'By Signing up, you are creating a patreon account and agree to patreon'),
                TextSpan(
                  text: ' Terms ',
                  style: TextStyle(fontSize: 8.sp,color: Colors.blue),
                ),
                TextSpan(
                  text:'and',
                ),
            TextSpan(
              text:' Privacy policy', recognizer: TapGestureRecognizer()
              ..onTap = () {
                print('Terms clicked');
              },
            style: TextStyle(fontSize: 8.sp,color: Colors.blue),
            ),
              ],
            ),
          ),
        ),

        ],
        ),
      ),
    );
  }

  Widget outline(String str) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, // Color must be here, not in the Container
          border: Border.all(
            color: Colors.black12, // Border color
            width: 3.0, // Border width
          ),
          borderRadius: BorderRadius.circular(
            10.0,
          ), // Optional: for rounded corners
        ),
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          Image.asset(
          'assets/img.png',
            width: 40.w,
            height: 40.h,
            fit: BoxFit.contain,
        ),
            Text(str,style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }
}
