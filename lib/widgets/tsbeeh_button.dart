import 'package:flutter/material.dart';

class TsbeehButton extends StatelessWidget {
  const TsbeehButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 150,
      backgroundColor: Colors.cyan,
      child: Text(
        'سبح',
        style: TextStyle(
          fontSize: 40,
          fontWeight: .w600,
          color: Colors.black,
        ),
      ),
    );
  }
}