import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

class HtmlWidgetRenderWidget extends StatefulWidget {
  String html;
  final double? fontSize;
  HtmlWidgetRenderWidget({super.key, required this.html, this.fontSize});

  @override
  State<HtmlWidgetRenderWidget> createState() => _HtmlWidgetRenderWidgetState();
}

class _HtmlWidgetRenderWidgetState extends State<HtmlWidgetRenderWidget> {
  @override
  void initState() {
    // widget.html = widget.html.length > 50
    //     ? widget.html.substring(0, 50)
    //     : widget.html; // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return HtmlWidget(
      // the first parameter (`html`) is required
      widget.html,

      // all other parameters are optional, a few notable params:

      // specify custom styling for an element
      // see supported inline styling below
      customStylesBuilder: (element) {
        if (element.classes.contains('foo')) {
          return {'color': 'red'};
        }

        return null;
      },

      customWidgetBuilder: (element) {
        if (element.attributes['foo'] == 'bar') {
          // render a custom block widget that takes the full width
          // return FooBarWidget();
        }

        if (element.attributes['fizz'] == 'buzz') {
          // render a custom widget inline with surrounding text
          // return InlineCustomWidget(
          //   child: FizzBuzzWidget(),
          // )
        }

        return null;
      },

      // this callback will be triggered when user taps a link
      onTapUrl: (url) {
        return true;
      },

      // select the render mode for HTML body
      // by default, a simple `Column` is rendered
      // consider using `ListView` or `SliverList` for better performance
      renderMode: RenderMode.column,

      // set the default styling for text
      textStyle: TextStyle(fontSize: widget.fontSize ?? 14),
    );
  }
}
