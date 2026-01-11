import 'package:product_management/utils/common_widgets/text_field_outline_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors_used/colors_used.dart';
class DetailRow extends StatelessWidget {
  const DetailRow({Key? key,required this.title1, required this.title2, required this.value1, required this.value2}) : super(key: key);
  final String title1;
  final String title2;
  final String value1;
  final String value2;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(top: 5, bottom: 5),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Container(
                    color: Colors.transparent,
                    width: (MediaQuery.of(context).size.width / 2) - 30,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(

                              padding: EdgeInsets.only(top: 5.0),
                              child: MyBullet(),
                            ),
                            Container(
                              width: (MediaQuery.of(context).size.width / 2) - 36,
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                title1,

                                style: GoogleFonts.lato(color: Colors.black54),
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 18),
                          child: Text(
                            value1,
                            style: GoogleFonts.lato(color: Colors.black),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Container(
                    color: Colors.transparent,
                    width: (MediaQuery.of(context).size.width / 2) - 50,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                          title2 == "" ? SizedBox() : const MyBullet(),
                            Container(
                              width: (MediaQuery.of(context).size.width / 2) - 60,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Text(
                                  title2,
                                  maxLines: 2,
                                  style: GoogleFonts.lato(color: Colors.black54),
                                ),
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 18),
                          child: Text(
                            value2,
                            style: GoogleFonts.lato(color: Colors.black, fontSize: 14),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 5, top: 10, bottom: 5),
              child: Container(
                color: Colors.grey.shade300,
                height: 1,
              ),
            )
          ],
        ),
      ),
    );
  }
}



class DetailRow2 extends StatelessWidget {
  const DetailRow2({Key? key,required this.title1, required this.title2, required this.value1, required this.value2}) : super(key: key);
  final String title1;
  final String title2;
  final String value1;
  final String value2;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(top: 5, bottom: 5),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Container(
                    color: Colors.transparent,
                    width: (MediaQuery.of(context).size.width / 2) - 30,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(

                              padding: EdgeInsets.only(top: 5.0),
                              child: MyBullet(),
                            ),
                            Container(
                              width: (MediaQuery.of(context).size.width / 2) - 36,
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                title1,

                                style: GoogleFonts.lato(color: themeColor),
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 18),
                          child: Text(
                            value1,
                            style: GoogleFonts.lato(color: themeColor),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Container(
                    color: Colors.transparent,
                    width: (MediaQuery.of(context).size.width / 2) - 50,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            const MyBullet(),
                            Container(
                              width: (MediaQuery.of(context).size.width / 2) - 60,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Text(
                                  title2,
                                  maxLines: 2,
                                  style: GoogleFonts.lato(color:themeColor),
                                ),
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 18),
                          child: Text(
                            value2,
                            style: GoogleFonts.lato(color: themeColor, fontSize: 14),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 5, top: 10, bottom: 5),
              child: Container(
                color: Colors.grey.shade300,
                height: 1,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class MyBullet extends StatelessWidget {
  const MyBullet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6.0,
      width: 6.0,
      decoration: const BoxDecoration(
        color: themeColor,
        shape: BoxShape.circle,
      ),
    );
  }
}


class DetailColumn extends StatelessWidget {
  const DetailColumn({Key? key,required this.title1,required this.value1}) : super(key: key);
  final String title1;
  final String value1;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(top: 5, bottom: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Container(
                color: Colors.transparent,
                width: (MediaQuery.of(context).size.width) - 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: (MediaQuery.of(context).size.width) - 30,
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          const MyBullet(),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                              width: (MediaQuery.of(context).size.width) - 60,
                              child: Text(
                                title1,
                                maxLines: 2,
                                style: GoogleFonts.lato(color: Colors.black54),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 18),
                      child: Text(
                        value1,
                        style: GoogleFonts.lato(color: Colors.black),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 5, top: 5),
              child: Container(
                color: Colors.grey.shade300,
                height: 1,
              ),
            )
          ],
        ),
      ),
    );
  }
}
class ColumnFormTile extends StatelessWidget {
  ColumnFormTile({Key? key,required this.title1, required this.widget,this.titleColor,this.isRequired}) : super(key: key);
  final String title1;
  final Widget widget;
  Color? titleColor;
  bool? isRequired;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(top: 5, bottom: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Container(
                color: Colors.transparent,
                width: (MediaQuery.of(context).size.width) - 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: (MediaQuery.of(context).size.width) - 30,
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          const MyBullet(),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                              width: (MediaQuery.of(context).size.width) - 60,
                              child: isRequired == true ?  Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: title1,
                                    ),
                                    const TextSpan(
                                      text: ' *',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold
                                      ),
                                    ),
                                    
                                  ],
                                ),
                              ) : Text(
                                title1,
                                maxLines: 2,
                                style: GoogleFonts.lato(color: titleColor?? themeColor),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Padding(padding: const EdgeInsets.only(left: 18), child: widget)
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 5, top: 5),
              child: Container(
                color: Colors.grey.shade300,
                height: 1,
              ),
            )
          ],
        ),
      ),
    );
  }
}

 Widget dropDownWidget(
      {required String initialValue,
      required List<String> dropDownValueList,
      Key? key,
      required void Function(String?)? onChanged}) {
    return Container(
      margin: const EdgeInsets.only(left: 10, right: 10),
      padding: const EdgeInsets.only(top: 10.0),
      child: DropdownButton<String>(
        key: key,
        isExpanded: true,
        isDense: true,
        icon: const Icon(Icons.keyboard_arrow_down),
        underline: Container(),
        value: initialValue,
        onChanged: onChanged,
        onTap: () {},
        items: dropDownValueList.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      ),
    );
  }
Widget dropDownWidgetWithImage(
    {required String initialValue,
      required List<String> dropDownValueList,
      Key? key,
      required void Function(String?)? onChanged}) {
  return Container(
    margin: const EdgeInsets.only(left: 10, right: 10),
    padding: const EdgeInsets.only(top: 10.0),
    child: DropdownButton<String>(
      key: key,
      isExpanded: true,
      isDense: true,
      icon: const Icon(Icons.keyboard_arrow_down),
      underline: Container(),
      value: initialValue,
      onChanged: onChanged,
      onTap: () {},
      items: dropDownValueList.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: value == "--Select--"?Text(value):Text('● '+ value),
        );
      }).toList(),
    ),
  );
}


   Widget textField(
      {required TextEditingController controller,
      required bool isReadonly,
      void Function(String)? onChanged,
      required List<TextInputFormatter> inputFormatters,
      TextInputType? keyboardType,
      Color? color,
      void Function()? onTap,
      Key? key,
      FocusNode? focusNode}) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Column(
        children: [
          // Align(alignment: Alignment.centerLeft, child: Text(titleText)),
          TextFormField(
            key: key,
            focusNode: focusNode,
            cursorColor: Colors.black,
            textInputAction: TextInputAction.done,
            // keyboardType: const TextInputType.numberWithOptions(signed: true),
            inputFormatters: inputFormatters,
            readOnly: isReadonly,
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
                isDense: true,
                hintText: '',
                fillColor: color ?? textFieldColor,
                filled: true,
                contentPadding: const EdgeInsets.fromLTRB(
                  13,
                  8,
                  8,
                  8,
                ),
                focusedBorder: buildOutlineInputBorder(),
                disabledBorder: buildOutlineInputBorder(),
                enabledBorder: buildOutlineInputBorder(),
                errorBorder: buildOutlineInputBorder(),
                focusedErrorBorder: buildOutlineInputBorder(),
                border: buildOutlineInputBorder()),
            onChanged: onChanged,
            onTap: onTap,
          ),
        ],
      ),
    );
  }