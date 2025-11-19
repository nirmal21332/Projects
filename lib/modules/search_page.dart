import 'package:beginner_proj/modules/results/error_page.dart';
import 'package:beginner_proj/modules/results/result_page.dart';
import 'package:beginner_proj/modules/results/search_home.dart';
import 'package:beginner_proj/theme/app_colors.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:beginner_proj/modules/search_controller.dart';

final controller = SearchController();

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController textController = TextEditingController();

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.bgGradient,
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 30),
                Row(
                  children: [
                    SizedBox(width: 30),
                    Flexible(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField(
                          cursorColor: AppColors.lightPurple,
                          controller: textController,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(0),
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            fillColor: AppColors.lightPurple,
                            prefixIcon: Icon(Icons.search, color: Colors.white),
                            border: InputBorder.none,
                            labelText: 'Search..',
                            suffixIcon: IconButton(
                              onPressed: () {
                                textController.clear();
                                controller.clearSearch();
                              },
                              icon: Icon(Icons.clear, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 30),

                    ElevatedButton(
                      onPressed: () async {
                        controller.clearSearch();
                        await controller.getWeather(textController.text);
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 14.0,
                          horizontal: 20,
                        ),
                        child: Text('Go'),
                      ),
                    ),
                    SizedBox(width: 30),
                  ],
                ),

                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child:
                      controller.response == null &&
                          !controller.isSearching &&
                          controller.error == null
                      ? SearchHome()
                      : controller.isSearching
                      ? Container(
                          height: MediaQuery.of(context).size.height - 150,
                          width: MediaQuery.of(context).size.width,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 50,
                                width: 50,
                                child: CircularProgressIndicator(
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        )
                      : controller.response != null
                      ? ResultPage(
                          weatherState: controller.response!.weatherState,
                          maxTemp: controller.maxTempFormatted!,
                          minTemp: controller.minTempFormatted!,
                          currentTemp: controller.currentTempFormatted!,
                          city: controller.cityFormatted!,
                          imageAsset: controller.imageAsset!,
                          country: controller.response!.country,
                          week: controller.response!.alldays!,
                          onClear: () {
                            textController.clear();
                            controller.clearSearch();
                          },
                        )
                      : controller.error != null
                      ? ErrorPage(error: controller.error!)
                      : SizedBox(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
