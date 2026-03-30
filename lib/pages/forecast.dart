import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ForecastPage extends StatelessWidget {
  const ForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CityTextStyle = TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final GreatWhiteTextStyle = TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final SmallWhiteTextStyle = TextStyle(
        color: Colors.white,
        fontSize: 12,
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

    final SmallGreyTextStyle = TextStyle(
        color: Colors.white54,
        fontSize: 10,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final drizzle = 'assets/icons/Drizzle.svg';
    final sunny = 'assets/icons/sun.svg';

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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '/home');
                        },
                        child: Text('Mumbai', style: CityTextStyle),
                      ),
                      Text('Current Location', style: SmallGreyTextStyle),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/location');
                        },
                        icon: const Icon(Icons.map_outlined, color: Colors.white54, size: 21),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/setting');
                        },
                        icon: const Icon(Icons.settings_outlined, color: Colors.white54, size: 21),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Row(
                children: [
                  Text('Forecast', style: GreatWhiteTextStyle),
                ],
              ),
              const SizedBox(height: 50),
              Text('Hourly Forecast', style: GreatGreyTextStyle),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    HourlyItem('10:00', drizzle, SmallWhiteTextStyle),
                    HourlyItem('11:00', drizzle, MiddleGreyTextStyle),
                    HourlyItem('12:00', sunny, MiddleGreyTextStyle),
                    HourlyItem('13:00', sunny, MiddleGreyTextStyle),
                    HourlyItem('14:00', sunny, MiddleGreyTextStyle),
                    HourlyItem('15:00', sunny, MiddleGreyTextStyle),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              Text('Daily Forecast', style: GreatGreyTextStyle),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    DailyItem(
                        '26 Dec', drizzle, '26°', '16°', SmallWhiteTextStyle,
                        SmallGreyTextStyle),
                    DailyItem(
                        '27 Dec', drizzle, '26°', '16°', SmallWhiteTextStyle,
                        SmallGreyTextStyle),
                    DailyItem(
                        '28 Dec', sunny, '26°', '16°', SmallWhiteTextStyle,
                        SmallGreyTextStyle),
                    DailyItem(
                        '29 Dec', sunny, '26°', '16°', SmallWhiteTextStyle,
                        SmallGreyTextStyle),
                    DailyItem(
                        '30 Dec', sunny, '26°', '16°', SmallWhiteTextStyle,
                        SmallGreyTextStyle),
                    DailyItem(
                        '31 Dec', drizzle, '24°', '14°', SmallWhiteTextStyle,
                        SmallGreyTextStyle)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget HourlyItem(String time, String icon, TextStyle tStyle) {
    return Padding(
      padding: const EdgeInsets.only(right: 30),
      child: Column(
        children: [
          Text(time, style: tStyle),
          const SizedBox(height: 10),
          SvgPicture.asset(
            icon,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }

  Widget DailyItem(String date, String icon, String maxTemp, String minTemp,
      TextStyle wTStyle, TextStyle gTStyle) {
    return Padding(
      padding: const EdgeInsets.only(right: 30),
      child: Column(
        children: [
          Text(date, style: wTStyle),
          const SizedBox(height: 10),
          SvgPicture.asset(
            icon,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
                Colors.white, BlendMode.srcIn),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/Up Arrow.svg',
                width: 11,
                height: 11,
                colorFilter: const ColorFilter.mode(
                    Colors.white54, BlendMode.srcIn),
              ),
              Text('$maxTemp', style: gTStyle),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/Down Arrow.svg',
                width: 11,
                height: 11,
                colorFilter: const ColorFilter.mode(
                    Colors.white54, BlendMode.srcIn),
              ),
              Text('$minTemp', style: gTStyle),
            ],
          ),
        ],
      ),
    );
  }
}
