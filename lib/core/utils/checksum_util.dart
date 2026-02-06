import 'package:gas_flutter/core/app_template/utils/language_getter.dart';

String checkLangAndSetNum(String num) {
  if (isEnglish) {
    return getEngNum(num);
  } else {
    return getNepStringNum(num);
  }
}

String getEngNum(String num) {
  var engNum = "";
  for (var i = 0; i < num.length; i++) {
    var charNum = num[i];
    if (charNum == "०") {
      engNum = "${engNum}0";
    } else if (charNum == "१") {
      engNum = "${engNum}1";
    } else if (charNum == "२") {
      engNum = "${engNum}2";
    } else if (charNum == "३") {
      engNum = "${engNum}3";
    } else if (charNum == "४") {
      engNum = "${engNum}4";
    } else if (charNum == "५") {
      engNum = "${engNum}5";
    } else if (charNum == "६") {
      engNum = "${engNum}6";
    } else if (charNum == "७") {
      engNum = "${engNum}7";
    } else if (charNum == "८") {
      engNum = "${engNum}8";
    } else if (charNum == "९") {
      engNum = "${engNum}9";
    } else {
      engNum = engNum + charNum;
    }
  }
  return engNum;
}

String getNepStringNum(String num) {
  var engNum = "";
  for (var i = 0; i < num.length; i++) {
    var charNum = num[i];
    if (charNum == "0") {
      engNum = "$engNum०";
    } else if (charNum == "1") {
      engNum = "$engNum१";
    } else if (charNum == "2") {
      engNum = "$engNum२";
    } else if (charNum == "3") {
      engNum = "$engNum३";
    } else if (charNum == "4") {
      engNum = "$engNum४";
    } else if (charNum == "5") {
      engNum = "$engNum५";
    } else if (charNum == "6") {
      engNum = "$engNum६";
    } else if (charNum == "7") {
      engNum = "$engNum७";
    } else if (charNum == "8") {
      engNum = "$engNum८";
    } else if (charNum == "9") {
      engNum = "$engNum९";
    } else {
      engNum = engNum + charNum;
    }
  }
  return engNum;
}
