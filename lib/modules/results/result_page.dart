import 'package:beginner_proj/models/weather_model.dart';
import 'package:beginner_proj/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({
    super.key,
    required this.weatherState,
    required this.maxTemp,
    required this.minTemp,
    required this.currentTemp,
    required this.city,
    required this.imageAsset,
    required this.country,
    required this.onClear,
    required this.week,
  });

  final String country,
      city,
      currentTemp,
      maxTemp,
      minTemp,
      weatherState,
      imageAsset;
  final List<NextDays> week;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 15),
              child: Text(
                city.toUpperCase(),
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(right: 15),
              child: Text(country, textAlign: TextAlign.end),
            ),
            SizedBox(height: 15),

            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: 350,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 70),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text('Today'),
                          ),
                        ],
                      ),

                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Row(
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.arrow_upward,
                                        color: AppColors.lightRed,
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        '$maxTemp',
                                        style: TextStyle(fontSize: 24),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.arrow_downward,
                                        color: AppColors.lightPurple,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        '$minTemp',
                                        style: TextStyle(fontSize: 24),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Text('$currentTemp', style: TextStyle(fontSize: 96)),
                        ],
                      ),

                      Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Container(
                          width: double.infinity,
                          height: 1,
                          color: AppColors.white.withOpacity(0.3),
                        ),
                      ),
                      Text(weatherState),
                    ],
                  ),
                ),

                Positioned(
                  top: -70,
                  left: 10,
                  child: Container(
                    width: 200,
                    height: 200,
                    child: Image(image: AssetImage(imageAsset)),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Padding(
              padding: EdgeInsets.only(left: 15),
              child: Text('Next days'),
            ),
            SizedBox(height: 30),
            Container(
              width: double.infinity,
              height: 150,
              child: ListView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                children: [
                  ...week
                      .skip(1)
                      .map(
                        (e) => Container(
                          child: Row(
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    height: 150,
                                    width: 120,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.arrow_upward,
                                              color: AppColors.lightRed,
                                              size: 13,
                                            ),

                                            SizedBox(width: 5),
                                            Text(
                                              '${e.maxTemp.toStringAsFixed(0)}',
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 5),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.arrow_downward,
                                              color: AppColors.lightPurple,
                                              size: 13,
                                            ),

                                            SizedBox(width: 5),
                                            Text(
                                              '${e.minTemp.toStringAsFixed(0)}',
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 20),

                                        Text(
                                          e.date.split('-').reversed.join('/'),
                                          style: TextStyle(fontSize: 12),
                                        ),

                                        SizedBox(height: 10),
                                      ],
                                    ),
                                  ),

                                  Positioned(
                                    top: -20,
                                    left: 15,
                                    child: Container(
                                      width: 90,
                                      height: 70,
                                      child: Image(
                                        image: AssetImage(
                                          'assets/${e.weatherState.toLowerCase().replaceAll('', '_')}.png',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 20),
                            ],
                          ),
                        ),
                      ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 80, vertical: 30),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                ),
                onPressed: onClear,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Clear'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
