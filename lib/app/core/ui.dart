import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';


class Ui {
  static Html applyHtml(String html,
      {TextStyle? style,
        TextAlign? textAlign,
        Alignment alignment = Alignment.centerLeft}) {
    return Html(
      data: html.replaceAll('\r\n', ''),
      // customRender: {
      //   "p": (RenderContext context, Widget child) {
      //     return Text(
      //       context.tree.element.text,
      //       textAlign: textAlign,
      //       style: style == null
      //           ? Get.textTheme.bodyText1.merge(TextStyle(fontSize: 11))
      //           : style.merge(TextStyle(fontSize: 11)),
      //     );
      //   },
      // },
    );
  }

}
