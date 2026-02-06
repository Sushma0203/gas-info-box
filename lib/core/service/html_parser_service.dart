import 'package:html/dom.dart';
import 'package:html/parser.dart';

class HtmlParserService {
  static String? parseImage(String html) {
    final Document document = parse(html);
    final Element? imgElement =
        document.getElementsByTagName('img').firstOrNull;
    final String? imageUrl =
        (imgElement?.attributes.containsKey('src') ?? false)
            ? imgElement?.attributes['src']
            : null;
    return imageUrl;
  }
}
