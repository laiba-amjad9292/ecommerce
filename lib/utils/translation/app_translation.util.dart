import 'package:get/get.dart';
import 'package:ecommerce/utils/translation/ar.dart';
import 'package:ecommerce/utils/translation/de.dart';
import 'package:ecommerce/utils/translation/en.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {"en": en, 'de': de, "ar": ar};
}
