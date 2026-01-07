import 'package:flutter/material.dart';
import 'dart:async';

import 'OTPwithTimer/OtpWidget.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false
      ),
      home: const OTPVerification(),
    );
  }
}

class OTPVerification extends StatefulWidget {
  const OTPVerification({super.key});
  @override
  State<OTPVerification> createState() => _OTPVerificationState();
}

class _OTPVerificationState extends State<OTPVerification> {

  int secondsRemaining = 30;
  bool enableResend = false;
  bool isOtpEntered=false;
  late Timer timer;
  var h;
  var w;
  


  @override
  initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsRemaining != 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        setState(() {
          enableResend = true;
        });
      }
    });
  }


  void _resendCode() {
    //other code here
    setState((){
      secondsRemaining = 30;
      enableResend = false;
    });
  }
  
   @override
  dispose(){
    timer.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    h = MediaQuery.of(context).size.height;
    w = MediaQuery.of(context).size.width;
    // tabLabel = context.watch<LandingBloc>().state.tabLabel;
    return 
    // MultiBlocProvider(
    //   providers: [
    //     BlocProvider<LandingBloc>(
    //       create: (context) => LandingBloc(),
    //     ),
    //   ],
       Scaffold(
          appBar: AppBar(title: const Text(" CUSTOM OTP SCREEN"),),
          body: SingleChildScrollView(
              child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 24),
              child: Column(
                children: [
                Container(
                  decoration: BoxDecoration(border: Border.all(color: Colors.black54),
                  borderRadius: BorderRadius.circular(5)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                       "Enter Notification",
                        style: TextStyle(
                            fontSize:20,fontWeight: FontWeight.w500,color: Colors.black87,),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      const Text(
                        "Strings.verificationMessage + Strings.verificationMessage1",
                        style: TextStyle(
                            fontSize:20,fontWeight: FontWeight.w500,color: Colors.black,),
                      ), 
                      const Text(
                            "Phone Num: 9789045678",
                            style: TextStyle(
                            fontSize:18,fontWeight: FontWeight.w500,color: Colors.black,),
                          ),
                      const Text(
                        " VerificationCode:",
                        style: TextStyle(
                            fontSize:20,fontWeight: FontWeight.w500,color: Colors.deepPurple,),
                      ),
                      Divider(),
                      const SizedBox(
                        height: 6,
                      ),
                      SizedBox(height: 60, child: OTPScreen()),
                      const SizedBox(
                        height: 8,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),

                if(!isOtpEntered)
                 enableResend? ElevatedButton(onPressed: (){
                  // write a logic resend code here..
                  _resendCode();

                 }, child: const Text("resend")):
                  Text(
                  "sendAnother code in $secondsRemaining sec",
                  style:
                      const TextStyle(fontSize:16,fontWeight: FontWeight.w400,color: Colors.blue,),
                ),
                if(isOtpEntered)
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(
                      width: 7,
                    ),
                    Text(
                      " verifying",
                      style: TextStyle(
                         fontSize: 16,fontWeight: FontWeight.w400,color: Colors.grey,),
                    ),
                  ],
                )
              ]),
            ),
          ))
          );
  }
}
