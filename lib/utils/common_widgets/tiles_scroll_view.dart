import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors_used/colors_used.dart';

Container headerTile({required double width, required String title,required Color bgColor,required Color txtColor}) {
  return Container(
    
    decoration: BoxDecoration(    border: Border.all(color: Colors.grey.shade300)
, color: bgColor),
    width: width,
    height: 50,
   
    child: Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 0),
        child: Text(title,textAlign: TextAlign.center, style: GoogleFonts.lato(fontSize: 14, color: txtColor, fontWeight: FontWeight.w400)),
      ),
    ),
  );
}
Container recordTile({required double width, required String value,required Color txtColor}) {
  return Container(
    width: width,
    height: 50,
     decoration: BoxDecoration(    border: Border.all(color: Colors.grey.shade300)
),
    child: Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 0),
        child: Text(value, style: returnListTextStyle(txtColor: txtColor),textAlign: TextAlign.center,),
      ),
    ),
  );
}
Container recordTileModel({required double width, required String value,required Color txtColor}) {
  return Container(
    width: width,
    height: 50,
    decoration: BoxDecoration(    border: Border.all(color: Colors.grey.shade300)
    ),
    child: Center(
        child :Row(
          mainAxisAlignment: MainAxisAlignment.center, //Center Row contents horizontally,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(value, style: returnListTextStyle(txtColor: txtColor),textAlign: TextAlign.center,),
            SizedBox(width: 6),
            SvgPicture.asset(
              'assets/images/questionMark.svg',
              height: 15,
              width: 15,
            )
          ],
        ),

      ),

  );
}
Container recordTileUnderline({required double width, required String value,required Color txtColor}) {
  return Container(
    width: width,
    height: 50,
     decoration: BoxDecoration(    border: Border.all(color: Colors.grey.shade300)
),
    child: Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 0),
        child: Text(value ,style: returnListTextStyleUnderLine(txtColor: txtColor),textAlign: TextAlign.center,),
      ),
    ),
  );
}

Container recordTileAct({required double width, required String value,required Color txtColor}) {
  return Container(
    width: width,
    height: 50,
     decoration: BoxDecoration( border: Border.all(color: Colors.grey.shade300)
),
    child: Center(
      child: SvgPicture.asset(value,height: 15,),
       
      
    ),
  );
}



TextStyle returnListTextStyle({required txtColor}) {
  return GoogleFonts.lato(fontSize: 10, fontWeight: FontWeight.w400,color: txtColor);
}
TextStyle returnListTextStyleUnderLine({required txtColor}) {
  return GoogleFonts.lato(fontSize: 14, fontWeight: FontWeight.w400,color: txtColor,decoration: TextDecoration.underline,decorationColor : txtColor);
}
TextStyle returnHeadingStyle() {
  return GoogleFonts.lato(fontSize: 14, color: themeColor, fontWeight: FontWeight.w400);
}

TextStyle returnTitleStyle(){
  return GoogleFonts.lato(color: Colors.black, fontSize: 15);
}