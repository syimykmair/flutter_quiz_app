import 'package:flutter/material.dart';

class StartButton extends StatelessWidget {

  final VoidCallback onPressed;


  const StartButton({
    super.key,
    required this.onPressed
  });


  @override
  Widget build(BuildContext context){

    return SizedBox(

      width:200,
      height:48,

      child: ElevatedButton(

        onPressed:onPressed,

        style:ElevatedButton.styleFrom(
          backgroundColor:Color(0xff6674F5),
          shape:RoundedRectangleBorder(
            borderRadius:BorderRadius.circular(6),
          ),
        ),


        child:const Text(
          "START",
          style:TextStyle(
            color:Colors.white,
            fontSize:16,
            fontWeight:FontWeight.bold,
          ),
        ),

      ),
    );
  }
}