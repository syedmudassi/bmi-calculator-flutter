import 'package:flutter/material.dart';
import '../constant.dart';

class BottomButton extends StatelessWidget {

  BottomButton(this.ButtonTitle,this.onTap);

  final String ButtonTitle;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: kBottomContainerColor,
        margin: EdgeInsets.only(top: 10),
        width: double.infinity,
        height: kBottomContainerHeight,
        child: Center(
          child: Text(ButtonTitle,
            style: kBottomContainertextstyle,
          ),
        ),
      ),
    );
  }
}