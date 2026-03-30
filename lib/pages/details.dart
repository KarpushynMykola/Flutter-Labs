import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final CityTextStyle = TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final WhiteTextStyle = TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.w400,
        fontFamily: 'UbuntuCondensent'
    );

    final GreatGreyTextStyle = TextStyle(
        color: Colors.white54,
        fontSize: 24,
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
                  Text('Details', style: WhiteTextStyle),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, '/forecast');
                    },
                    child: Text('Forecast', style: GreatGreyTextStyle,),
                  )
                ],
              ),
              const SizedBox(height: 30),

              DetailItem('Precipitation', '0.0 mm', MiddleGreyTextStyle, CityTextStyle),
              DetailItem('SE Wind', '10.23 km/h', MiddleGreyTextStyle, CityTextStyle),
              DetailItem('Humidity', '56 %', MiddleGreyTextStyle, CityTextStyle),
              DetailItem('Visibility', '14.83 km', MiddleGreyTextStyle, CityTextStyle),
              DetailItem('UV', 'Lowest', MiddleGreyTextStyle, CityTextStyle),
              DetailItem('Pressure', '1012 hPa', MiddleGreyTextStyle, CityTextStyle),
            ],
          ),
        ),
      ),
    );
  }

  Widget DetailItem(String label, String value, TextStyle lTStyle, TextStyle vTStyle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: lTStyle),
          const SizedBox(height: 5),
          Text(value, style: vTStyle),
        ],
      ),
    );
  }
}