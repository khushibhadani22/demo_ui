import 'package:flutter/material.dart';

import '../../../constant/style/global_font_style.dart';

//First Screen RichText
Widget richTimeTextWidget(text, text1, style, style1) {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(text: text, style: style),
        TextSpan(text: text1, style: style1),
      ],
    ),
  );
}

Widget richTextWithIconWidget() {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(text: "m, t, w, t, f, s, s  ", style: richListTileStyle),
        TextSpan(
            text: "| ",
            style: richListTileStyle.copyWith(fontWeight: FontWeight.w400)),
        TextSpan(text: "10:15 PM", style: richListTileStyle),
      ],
    ),
  );
}
