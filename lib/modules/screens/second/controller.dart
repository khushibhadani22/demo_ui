import 'package:get/get.dart';

import '../../../constant/color/global_color.dart';
import '../../../constant/const/global_const.dart';
import 'model.dart';

class Screen2Controller extends GetxController {
  RxList<CreditCard> creditCardList = RxList<CreditCard>([
    CreditCard(
        title: "MY PROFILE",
        cardIcon: profileImage,
        cardBGColor: creditCard1Color),
    CreditCard(
        title: "SBI DEBIT CARD",
        cardIcon: discoverImage,
        cardBGColor: creditCard2Color),
    CreditCard(
        title: "HDFC", cardIcon: visaCardImage, cardBGColor: creditCard3Color),
    CreditCard(
        title: "KOTAK",
        cardIcon: rupayCardImage,
        cardBGColor: creditCard4Color),
    CreditCard(
        title: "UNI",
        cardIcon: americanCardImage,
        cardBGColor: creditCard5Color),
    CreditCard(
        title: "ONE CARD",
        cardIcon: oneCardImage,
        cardBGColor: creditCard6Color),
    CreditCard(
        title: "Sbi Debit Card",
        cardIcon: discoverImage,
        cardBGColor: creditCard7Color),
    CreditCard(
        title: "HDFC", cardIcon: visaCardImage, cardBGColor: creditCard8Color),
    CreditCard(
        title: "KOTAK",
        cardIcon: rupayCardImage,
        cardBGColor: creditCard9Color),
    CreditCard(
        title: "UNI",
        cardIcon: americanCardImage,
        cardBGColor: creditCard10Color),
    CreditCard(
        title: "ONE CARD",
        cardIcon: oneCardImage,
        cardBGColor: creditCard11Color),
  ]);
}
