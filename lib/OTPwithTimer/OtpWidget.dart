// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OTPScreen extends StatefulWidget {


  @override
  OTPScreenState createState() => OTPScreenState();
}

class OTPScreenState extends State<OTPScreen> {
  late List<TextEditingController> _controllers;
  bool isOtpEntered= false;

  @override
  void initState() {
        _controllers = List.generate(6, (index) => TextEditingController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _textFieldOTP(first: true, last: false,controller:_controllers[0]),
              _textFieldOTP(first: false, last: false,controller:_controllers[1]),
              _textFieldOTP(first: false, last: false,controller:_controllers[2]),
              _textFieldOTP(first: false, last: false,controller:_controllers[3]),
              _textFieldOTP(first: false, last: false,controller:_controllers[4]),
              _textFieldOTP(first: false, last: true,controller:_controllers[5]),
            ],
          ),
        ),
      ),
    );
  }

  bool isAllFieldsFilled() {
    return _controllers.every((controller) => controller.text.length == 1);
  }

  Widget _textFieldOTP({required bool first, last,required TextEditingController controller}) => Expanded(
      child: Container(
        height: 100,
        width: 10,
        padding: const EdgeInsets.all(5.0),
        child: TextField(
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.digitsOnly
          ],
          maxLength: 1,
          controller: controller,
          onChanged: (value) {
            if (value.length == 1 && last == false) {
              FocusScope.of(context).nextFocus();
            }
            if (value.isEmpty && first == false) {
              FocusScope.of(context).previousFocus();
            }
            setState(() {
              isOtpEntered = isAllFieldsFilled();
            });
            
            if(last==true && value.isNotEmpty){
              FocusScope.of(context).unfocus();
            }
          },
          showCursor: true,
          readOnly: false,
          textAlign: TextAlign.center,
          style:  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
                counterText: '',
                enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(width: 1, color: Colors.grey),
                borderRadius: BorderRadius.circular(5)),
                focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(width: 1, color: Colors.blue),
                borderRadius: BorderRadius.circular(50)),
          ),
        ),
      
      ),
    );
}