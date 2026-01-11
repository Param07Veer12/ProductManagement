import 'package:product_management/utils/common_widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/common_widgets/colors_used/colors_used.dart';

/*
on push :
Navigator.of(context)
                .push(PageRouteBuilder(
                opaque: false,
                pageBuilder: (BuildContext context, _, __) => PopUpView(popUpTitle: "alert msg",)));
 */

class PopUpInfoView extends StatefulWidget {
  final popUpTitle;
  final popupDes;
  final VoidCallback voidCallback;
  final VoidCallback voidCallbackYes;

  const PopUpInfoView(
      {Key? key, this.popUpTitle, this.popupDes, required this.voidCallback,required this.voidCallbackYes})
      : super(key: key);

  @override
  _PopUpInfoViewState createState() => _PopUpInfoViewState();
}

class _PopUpInfoViewState extends State<PopUpInfoView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.black.withOpacity(.7),
          body: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                color: Colors.transparent,
              ),
              Center(
                child: Container(
                  height: 250,
                  width: 340,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(0.0),
                          bottomRight: Radius.circular(10.0),
                          topLeft: Radius.circular(0.0),
                          bottomLeft: Radius.circular(10.0)),
                      color: Colors.white),
                  child: Stack(
                    children: [
                      Container(
                          height: 70,
                          decoration: BoxDecoration(color: popUpHeaderBg),
                          child: Card(
                            color: popUpHeaderBg,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0.0),
                            ),
                            elevation: 2,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                ),
                                SvgPicture.asset("assets/images/info_icon.svg"),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(widget.popUpTitle,
                                    style: GoogleFonts.lato(
                                        color: themeColor,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600))
                              ],
                            ),
                          )),
                      Positioned(
                          top: 100,
                          left: 10,
                          child: Container(
                              width: 340,
                              color: Colors.white,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 20,
                                  ),
                                  SvgPicture.asset(
                                      "assets/images/blue_tick_icon.svg"),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(child: Text(widget.popupDes,
                                      style: GoogleFonts.lato(
                                          color: themeColor,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600))),
                                  SizedBox(
                                    width: 10,
                                  )
                                ],
                              ))),
                      Positioned(
                        bottom: 20,
                        left: (340 / 2) - 60,
                        child: Row(children: [
                          GestureDetector(
                              onTap: widget.voidCallback,
                              child: Container(
                                  width: 100,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: Colors.blueAccent, width: 1),
                                    color: Colors.red,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey,
                                        blurRadius: 5.0,
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                      child: Text(
                                    "No",
                                    style: GoogleFonts.lato(
                                        color: Colors.white, fontSize: 18),
                                  )))),
                          SizedBox(
                            width: 10,
                          ),
                          GestureDetector(
                              onTap: widget.voidCallbackYes,
                              child: Container(
                                  width: 100,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: themeColor,
                                    border: Border.all(
                                        color: Colors.white, width: 1),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey,
                                        blurRadius: 5.0,
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                      child: Text(
                                    "Yes",
                                    style: GoogleFonts.lato(
                                        color: Colors.white, fontSize: 18),
                                  )))),
                        ]),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PopUpConfirmationView extends StatefulWidget {
  final popUpTitle;
  final popupDes;
  final VoidCallback voidCallback;

  const PopUpConfirmationView(
      {Key? key, this.popUpTitle, this.popupDes, required this.voidCallback})
      : super(key: key);

  @override
  _PopUpConfirmatioViewState createState() => _PopUpConfirmatioViewState();
}

class _PopUpConfirmatioViewState extends State<PopUpConfirmationView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.black.withOpacity(.7),
          body: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                color: Colors.transparent,
              ),
              Center(
                child: Container(
                  height: 250,
                  width: 340,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(0.0),
                          bottomRight: Radius.circular(10.0),
                          topLeft: Radius.circular(0.0),
                          bottomLeft: Radius.circular(10.0)),
                      color: Colors.white),
                  child: Stack(
                    children: [
                      Container(
                          height: 70,
                          decoration:
                              BoxDecoration(color: popUpHeaderConfirmationBg),
                          child: Card(
                            color: popUpHeaderConfirmationBg,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0.0),
                            ),
                            elevation: 2,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                ),
                                SvgPicture.asset(
                                    "assets/images/greenHeadCheck.svg"),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(widget.popUpTitle,
                                    style: GoogleFonts.lato(
                                        color: Colors.green,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600))
                              ],
                            ),
                          )),
                      Positioned(
                          top: 100,
                          left: 10,
                          child: Container(
                              width: 340,
                              color: Colors.white,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 20,
                                  ),
                                  SvgPicture.asset(
                                      "assets/images/greenCheck.svg"),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                      child: Text(widget.popupDes,
                                          style: GoogleFonts.lato(
                                              color: Colors.black,
                                              fontSize: 17,
                                              fontWeight: FontWeight.w600))),
                                  SizedBox(width: 10)
                                ],
                              ))),
                      Positioned(
                        bottom: 20,
                        left: (440 / 2) - 10,
                        child: Row(children: [
                          GestureDetector(
                              onTap: widget.voidCallback,
                              child: Container(
                                  width: 100,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: Colors.white, width: 1),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey,
                                        blurRadius: 5.0,
                                      ),
                                    ],
                                    color: Colors.green,
                                  ),
                                  child: Center(
                                      child: Text(
                                    "OK",
                                    style: GoogleFonts.lato(
                                        color: Colors.white, fontSize: 18),
                                  )))),
                        ]),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PopUpAlert extends StatefulWidget {
  final popUpTitle;
  final VoidCallback onTapYes;
  final VoidCallback onTapNo;

  const PopUpAlert(
      {Key? key,
      this.popUpTitle,
      required this.onTapYes,
      required this.onTapNo})
      : super(key: key);

  @override
  _PopUpAlertState createState() => _PopUpAlertState();
}

class _PopUpAlertState extends State<PopUpAlert> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.black.withOpacity(.7),
          body: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                color: Colors.transparent,
              ),
              Center(
                child: Container(
                  height: 250,
                  width: 340,
                  color: Colors.transparent,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset("assets/pop_up/Popup.png"),
                      Positioned(
                          top: 85,
                          left: 0,
                          child: Container(
                              width: 340,
                              height: 50,
                              color: Colors.transparent,
                              child: Center(
                                  child: Text(widget.popUpTitle,
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.lato(
                                          color: Colors.black,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600))))),
                      Positioned(
                          bottom: 45,
                          left: 20,
                          child: GestureDetector(
                            onTap: widget.onTapNo,
                            child: Container(
                                width: 120,
                                height: 45,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(23),
                                  color: Colors.red,
                                ),
                                child: Center(
                                    child: Text(
                                  "NO",
                                  style: GoogleFonts.lato(
                                      color: Colors.white, fontSize: 18),
                                ))),
                          )),
                      Positioned(
                          bottom: 45,
                          right: 20,
                          child: GestureDetector(
                            onTap: widget.onTapYes,
                            child: Container(
                                width: 120,
                                height: 45,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(23),
                                  color: Colors.green,
                                ),
                                child: Center(
                                    child: Text(
                                  "YES",
                                  style: GoogleFonts.lato(
                                      color: Colors.white, fontSize: 18),
                                ))),
                          ))
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PopUpErrorView extends StatefulWidget {
  final popUpTitle;
  final popupDes;
  final VoidCallback voidCallback;

  const PopUpErrorView(
      {Key? key, this.popUpTitle, this.popupDes, required this.voidCallback})
      : super(key: key);

  @override
  _PopUpErrorViewState createState() => _PopUpErrorViewState();
}

class _PopUpErrorViewState extends State<PopUpErrorView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.black.withOpacity(.7),
          body: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                color: Colors.transparent,
              ),
              Center(
                child: Container(
                  height: 250,
                  width: 340,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(0.0),
                          bottomRight: Radius.circular(10.0),
                          topLeft: Radius.circular(0.0),
                          bottomLeft: Radius.circular(10.0)),
                      color: Colors.white),
                  child: Stack(
                    children: [
                      Container(
                          height: 70,
                          decoration:
                              BoxDecoration(color: popUpHeaderConfirmationBg),
                          child: Card(
                            color: backRegColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0.0),
                            ),
                            elevation: 2,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                ),
                              
                                SizedBox(
                                  width: 10,
                                ),
                                Text(widget.popUpTitle,
                                    style: GoogleFonts.lato(
                                        color: rejectedColor,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w600))
                              ],
                            ),
                          )),
                      Positioned(
                          top: 100,
                          left: 10,
                          child: Container(
                              width: 340,
                              color: Colors.white,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 20,
                                  ),
                                
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                      child: Text(widget.popupDes,
                                          style: GoogleFonts.lato(
                                              color: Colors.black,
                                              fontSize: 17,
                                              fontWeight: FontWeight.w600))),
                                  SizedBox(width: 10)
                                ],
                              ))),
                      Positioned(
                        bottom: 20,
                        left: (440 / 2) - 10,
                        child: Row(children: [
                          GestureDetector(
                              onTap: widget.voidCallback,
                              child: Container(
                                  width: 100,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: Colors.white, width: 1),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey,
                                        blurRadius: 5.0,
                                      ),
                                    ],
                                    color: Colors.red,
                                  ),
                                  child: Center(
                                      child: Text(
                                    "OK",
                                    style: GoogleFonts.lato(
                                        color: Colors.white, fontSize: 18),
                                  )))),
                        ]),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

