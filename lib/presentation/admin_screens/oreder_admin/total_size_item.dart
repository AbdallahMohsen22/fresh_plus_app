import 'package:flutter/material.dart';

class TotalOrdersItem extends StatelessWidget {
  String? title;
  String? size;
  TotalOrdersItem({required this.title,required this.size});
  @override
  Widget build(BuildContext context) {
    return Row(

      children: [
        Text(title!) ,
        Spacer(),
        Text(size!) ,

      ],
    );
  }
}
