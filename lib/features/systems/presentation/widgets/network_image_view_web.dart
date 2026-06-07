// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';

class NetworkImageView extends StatelessWidget {
  NetworkImageView({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    required this.fallback,
  }) : _viewType =
           'network-image-${url.hashCode}-${DateTime.now().microsecondsSinceEpoch}' {
    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
      final image = html.ImageElement()
        ..src = url
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.objectFit = _cssObjectFit(fit)
        ..style.border = '0'
        ..style.display = 'block';
      return image;
    });
  }

  final String url;
  final BoxFit fit;
  final Widget fallback;
  final String _viewType;

  static String _cssObjectFit(BoxFit fit) {
    switch (fit) {
      case BoxFit.contain:
        return 'contain';
      case BoxFit.fill:
        return 'fill';
      case BoxFit.fitWidth:
      case BoxFit.fitHeight:
      case BoxFit.scaleDown:
        return 'contain';
      case BoxFit.none:
        return 'none';
      case BoxFit.cover:
        return 'cover';
    }
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}
