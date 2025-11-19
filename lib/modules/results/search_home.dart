import 'package:beginner_proj/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SearchHome extends StatelessWidget {
  const SearchHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 60),

        Image(image: AssetImage('assets/welcome.png')),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 80.0, vertical: 60.0),
          child: Text(
            'Write the name of a city to know the weather in that city!',
            style: TextStyle(color: AppColors.white.withOpacity(0.5)),
          ),
        ),
      ],
    );
  }
}
