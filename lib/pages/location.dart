import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LocationPage extends StatelessWidget {
  const LocationPage({super.key});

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
                  Row (
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.grey, size: 21),
                      ),
                      Text("Select City", style: GreatGreyTextStyle,)
                    ],
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Colors.grey, size: 21),
                  ),
                ],
              ),
              const SizedBox(height: 50),

              CityItem ('Mumbai', '22°C', 'Light Drizzle', drizzle, CityTextStyle, GreatGreyTextStyle, MiddleGreyTextStyle),
              const SizedBox(height: 50,),
              CityItem ('Goa', '26°C', 'Sunny', sunny, CityTextStyle, GreatGreyTextStyle, MiddleGreyTextStyle)
            ],
          ),
        ),
      ),
    );
  }

  Widget CityItem(String name, String temp, String desc, String icon, TextStyle cTStyle, TextStyle tTSTyle, TextStyle dTStyle){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$name', style: cTStyle,),
            const SizedBox(height: 5,),
            Text('$temp', style: tTSTyle,),
            const SizedBox(height: 5,),
            Text('$desc', style: dTStyle,),
          ],
        ),
        SvgPicture.asset(
          icon,
          width: 40,
          height: 40,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ],
    );
  }
}