// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/ads.png
  AssetGenImage get ads => const AssetGenImage('assets/icons/ads.png');

  /// File path: assets/icons/course.png
  AssetGenImage get course => const AssetGenImage('assets/icons/course.png');

  /// File path: assets/icons/digital_services.png
  AssetGenImage get digitalServices =>
      const AssetGenImage('assets/icons/digital_services.png');

  /// File path: assets/icons/drive_offer.png
  AssetGenImage get driveOffer =>
      const AssetGenImage('assets/icons/drive_offer.png');

  /// File path: assets/icons/facebook.png
  AssetGenImage get facebook =>
      const AssetGenImage('assets/icons/facebook.png');

  /// File path: assets/icons/imo.png
  AssetGenImage get imo => const AssetGenImage('assets/icons/imo.png');

  /// File path: assets/icons/innovator.png
  AssetGenImage get innovator =>
      const AssetGenImage('assets/icons/innovator.png');

  /// File path: assets/icons/job.png
  AssetGenImage get job => const AssetGenImage('assets/icons/job.png');

  /// File path: assets/icons/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/icons/logo.png');

  /// File path: assets/icons/microjob.png
  AssetGenImage get microjob =>
      const AssetGenImage('assets/icons/microjob.png');

  /// File path: assets/icons/order.png
  AssetGenImage get order => const AssetGenImage('assets/icons/order.png');

  /// File path: assets/icons/quiz.png
  AssetGenImage get quiz => const AssetGenImage('assets/icons/quiz.png');

  /// File path: assets/icons/recharge.png
  AssetGenImage get recharge =>
      const AssetGenImage('assets/icons/recharge.png');

  /// File path: assets/icons/reselling.png
  AssetGenImage get reselling =>
      const AssetGenImage('assets/icons/reselling.png');

  /// File path: assets/icons/telegram.png
  AssetGenImage get telegram =>
      const AssetGenImage('assets/icons/telegram.png');

  /// File path: assets/icons/typing.png
  AssetGenImage get typing => const AssetGenImage('assets/icons/typing.png');

  /// File path: assets/icons/vendor.png
  AssetGenImage get vendor => const AssetGenImage('assets/icons/vendor.png');

  /// File path: assets/icons/welcome.png
  AssetGenImage get welcome => const AssetGenImage('assets/icons/welcome.png');

  /// File path: assets/icons/whatsapp.png
  AssetGenImage get whatsapp =>
      const AssetGenImage('assets/icons/whatsapp.png');

  /// File path: assets/icons/youtube.png
  AssetGenImage get youtube => const AssetGenImage('assets/icons/youtube.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    ads,
    course,
    digitalServices,
    driveOffer,
    facebook,
    imo,
    innovator,
    job,
    logo,
    microjob,
    order,
    quiz,
    recharge,
    reselling,
    telegram,
    typing,
    vendor,
    welcome,
    whatsapp,
    youtube,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/avatar.png
  AssetGenImage get avatar => const AssetGenImage('assets/images/avatar.png');

  /// File path: assets/images/banner.png
  AssetGenImage get banner => const AssetGenImage('assets/images/banner.png');

  /// List of all assets
  List<AssetGenImage> get values => [avatar, banner];
}

class $AssetsLottieGen {
  const $AssetsLottieGen();

  /// File path: assets/lottie/profile.json
  String get profile => 'assets/lottie/profile.json';

  /// List of all assets
  List<String> get values => [profile];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();

  /// File path: assets/svg/laptop.svg
  String get laptop => 'assets/svg/laptop.svg';

  /// File path: assets/svg/logo.svg
  String get logo => 'assets/svg/logo.svg';

  /// List of all assets
  List<String> get values => [laptop, logo];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsLottieGen lottie = $AssetsLottieGen();
  static const $AssetsSvgGen svg = $AssetsSvgGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
