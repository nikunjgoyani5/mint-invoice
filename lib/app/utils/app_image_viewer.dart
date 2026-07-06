import 'package:cached_network_image/cached_network_image.dart';

import '../../exports.dart';

class AppImageViewer {
  static showAssetImage(
      {required String path, BoxFit? boxFit, double? height, double? width}) {
    return Image.asset(
      path,
      fit: boxFit ?? BoxFit.contain,
      height: height,
      width: width,
    );
  }

  static showNetworkImage(
      {required String? url,
      BoxFit? boxFit,
      double? height,
      double? width,
      Widget? placeholder}) {
    return (url == null || url.isEmpty)
        ? placeholder ??
            Assets.icons.box.svg(
              fit: BoxFit.cover,
              width: 78,
              height: 90,
            )
        : CachedNetworkImage(
            imageUrl: url,
            fit: boxFit ?? BoxFit.contain,
            height: height,
            width: width,
            placeholder: (context, url) {
              return placeholder ??
                  Assets.icons.box.svg(
                    fit: BoxFit.cover,
                    width: 78,
                    height: 90,
                  );
            },
            errorWidget: (context, url, error) {
              return placeholder ??
                  Assets.icons.box.svg(
                    fit: BoxFit.cover,
                    width: 78,
                    height: 90,
                  );
            },
          );
  }
}
