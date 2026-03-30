import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {

    final CityTextStyle = TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final GreatGreyTextStyle = TextStyle(
        color: Colors.white54,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final MiddleGreyTextStyle = TextStyle(
        color: Colors.white54,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    return Scaffold(
      backgroundColor: Color(0xFF252525),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 70),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row (
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.grey, size: 21),
                      ),
                      Text("Setting", style: GreatGreyTextStyle,)
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 50),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Theme', style: CityTextStyle),
                  const SizedBox(height: 20),
                  Row (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dark Theme', style: GreatGreyTextStyle),
                          const SizedBox(height: 5),
                          Text('Join the Dark Side!', style: MiddleGreyTextStyle),
                        ],
                      ),
                      Icon(Icons.check, color: Colors.white, size: 24),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Light Theme', style: GreatGreyTextStyle),
                          const SizedBox(height: 5),
                          Text('Let There be Light!', style: MiddleGreyTextStyle),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 50),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Feedback', style: CityTextStyle),
                  const SizedBox(height: 20),
                  Row (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Report an Issue', style: GreatGreyTextStyle),
                          const SizedBox(height: 5),
                          Text('Facing an issue? Report and we’ll look into it.', style: MiddleGreyTextStyle),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Rate on Ap Store', style: GreatGreyTextStyle),
                          const SizedBox(height: 5),
                          Text('Enjoying the app? Leave a review on the App Store.', style: MiddleGreyTextStyle),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 50),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About', style: CityTextStyle),
                  const SizedBox(height: 20),
                  Row (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('About Weather', style: GreatGreyTextStyle),
                          const SizedBox(height: 5),
                          Text('Read a bit more about the app.', style: MiddleGreyTextStyle),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('The Team', style: GreatGreyTextStyle),
                          const SizedBox(height: 5),
                          Text('Get to know the team that made Weather a reality.', style: MiddleGreyTextStyle),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

