import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    final CityTextStyle = TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w400,
      fontFamily: 'UbuntuCondensent'
    );

    final TempTextStyle = TextStyle(
        color: Colors.white,
        fontSize: 96,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final MiddleGreyTextStyle = TextStyle(
        color: Colors.white54,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final SmallGreyTextStyle = TextStyle(
        color: Colors.white54,
        fontSize: 10,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    return Scaffold(
      backgroundColor: Color(0xFF252525),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 70),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Mumbai', style: CityTextStyle),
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
              const SizedBox(height: 100),

              Text('in sync', style: SmallGreyTextStyle),
              const SizedBox(height: 30),

              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/details');
                },
                child: Column(
                  children: [
                    Text('Friday, 25 December 2020', style: MiddleGreyTextStyle),
                    const SizedBox(height: 20),

                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(text: '22', style: TempTextStyle),
                          TextSpan(
                            text: '°C',
                            style: TempTextStyle.copyWith(
                              fontSize: 40,
                              fontWeight: FontWeight.normal,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Down Arrow.svg',
                              width: 21,
                              height: 21,
                              colorFilter: const ColorFilter.mode(Colors.white54, BlendMode.srcIn),
                            ),
                            Text('16°C', style: MiddleGreyTextStyle),
                          ],
                        ),
                        const SizedBox(width: 20),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Up Arrow.svg',
                              width: 21,
                              height: 21,
                              colorFilter: const ColorFilter.mode(Colors.white54, BlendMode.srcIn),
                            ),
                            Text('26°C', style: MiddleGreyTextStyle),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),
              Center(
                child: SvgPicture.asset(
                  'assets/icons/Drizzle.svg',
                  width: 128,
                  height: 128,
                    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              const SizedBox(height: 20),
              Text('Light Drizzle', style: MiddleGreyTextStyle),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/sunrise.svg',
                        width: 21,
                        height: 21,
                        colorFilter: const ColorFilter.mode(Colors.white54, BlendMode.srcIn),
                      ),
                      const SizedBox(width: 10),
                      Text('09:18 AM', style: MiddleGreyTextStyle),
                    ],
                  ),
                  const SizedBox(width: 30),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/sunset.svg',
                        width: 21,
                        height: 21,
                        colorFilter: const ColorFilter.mode(Colors.white54, BlendMode.srcIn),
                      ),
                      const SizedBox(width: 10),
                      Text('06:32 PM', style: MiddleGreyTextStyle),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}