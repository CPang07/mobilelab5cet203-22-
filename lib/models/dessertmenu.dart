// lib/models/dessertmenu.dart

enum DessertType {
  cake,
  iceCream,
  thaiDessert,
  bakery,
}

String getThaiLabel(DessertType type) {
  switch (type) {
    case DessertType.cake:
      return "เค้ก";
    case DessertType.iceCream:
      return "ไอศกรีม";
    case DessertType.thaiDessert:
      return "ของหวานไทย";
    case DessertType.bakery:
      return "เบเกอรี่";
  }
}

enum DessertPic {
  cakeChoco("เค้กช็อกโกแลต", "assets/images/cake_choco.webp"),
  cakeStrawberry("เค้กสตรอว์เบอร์รี่", "assets/images/cake_strawberry.png"),
  iceCreamVanilla("ไอศกรีมวานิลา", "assets/images/icecream_vanilla.webp"),
  iceCreamChoco("ไอศกรีมช็อกโกแลต", "assets/images/icecream_choco.avif"),
  thongYod("ทองหยอด", "assets/images/thongyod.png"),
  cookie("คุกกี้เนยสด", "assets/images/cookie.png"),
  macaron("มาการอง", "assets/images/macaron.png"),
  bualoy("บัวลอยเผือก", "assets/images/bualoy.png"),
  fruitTart("ทาร์ตผลไม้", "assets/images/fruit_tart.png"),
  mochiMatcha("โมจิชาเขียว", "assets/images/mochi_matcha.png"),
  brownie("บราวนี่", "assets/images/brownie.jpg"),
  tiramisu("ทีรามิสุ", "assets/images/tiramisu.jpg"),
  pancake("แพนเค้ก", "assets/images/pancake.jpg"),
  crepeCake("เครปเค้ก", "assets/images/crepe_cake.jpg"),
  khanomTuay("ขนมถ้วย", "assets/images/khanom_tuay.webp"),
  banoffee("บานอฟฟี่", "assets/images/banoffee.jpg");

  final String nameDessert;
  final String image;

  const DessertPic(this.nameDessert, this.image);
}

class DessertMenu {
  final String name;
  final DessertType type;
  final String component;
  final int price;
  final DessertPic dessertPic;

  DessertMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.dessertPic,
  });
}

List<DessertMenu> desserts = [
  DessertMenu(
    name: "เค้กช็อกโกแลต",
    type: DessertType.cake,
    component: "แป้ง, ช็อกโกแลต, ครีมสด",
    price: 300,
    dessertPic: DessertPic.cakeChoco,
  ),
  DessertMenu(
    name: "เค้กสตรอว์เบอร์รี่",
    type: DessertType.cake,
    component: "แป้ง, สตรอว์เบอร์รี่, ครีมสด",
    price: 350,
    dessertPic: DessertPic.cakeStrawberry,
  ),
  DessertMenu(
    name: "ไอศกรีมวนิลา",
    type: DessertType.iceCream,
    component: "นม, ไข่, กลิ่นวนิลา",
    price: 50,
    dessertPic: DessertPic.iceCreamVanilla,
  ),
  DessertMenu(
    name: "ไอศกรีมช็อกโกแลต",
    type: DessertType.iceCream,
    component: "นม, ไข่, ผงโกโก้",
    price: 55,
    dessertPic: DessertPic.iceCreamChoco,
  ),
  DessertMenu(
    name: "ทองหยอด",
    type: DessertType.thaiDessert,
    component: "ไข่แดงของเป็ด, น้ำตาลทราย",
    price: 100,
    dessertPic: DessertPic.thongYod,
  ),
  DessertMenu(
    name: "คุกกี้เนยสด",
    type: DessertType.bakery,
    component: "แป้ง, เนยสด, น้ำตาล, ไข่",
    price: 35,
    dessertPic: DessertPic.cookie,
  ),
  DessertMenu(
    name: "มาการอง",
    type: DessertType.bakery,
    component: "อัลมอนด์, ไข่ขาว, น้ำตาล, ครีม",
    price: 60,
    dessertPic: DessertPic.macaron,
  ),
  DessertMenu(
    name: "บัวลอยเผือก",
    type: DessertType.thaiDessert,
    component: "เผือก, กะทิ, น้ำตาล",
    price: 45,
    dessertPic: DessertPic.bualoy,
  ),
  DessertMenu(
    name: "ทาร์ตผลไม้",
    type: DessertType.bakery,
    component: "แป้ง, คัสตาร์ด, ผลไม้สด",
    price: 80,
    dessertPic: DessertPic.fruitTart,
  ),
  DessertMenu(
    name: "โมจิชาเขียว",
    type: DessertType.thaiDessert,
    component: "แป้งโมจิ, ถั่วแดง, ผงชาเขียว",
    price: 55,
    dessertPic: DessertPic.mochiMatcha,
  ),
  DessertMenu(
    name: "บราวนี่",
    type: DessertType.bakery,
    component: "แป้ง, ช็อกโกแลต, ไข่, เนย",
    price: 70,
    dessertPic: DessertPic.brownie,
  ),
  DessertMenu(
    name: "ทีรามิสุ",
    type: DessertType.bakery,
    component: "ครีมชีส, กาแฟ, โกโก้",
    price: 95,
    dessertPic: DessertPic.tiramisu,
  ),
  DessertMenu(
    name: "แพนเค้ก",
    type: DessertType.bakery,
    component: "แป้ง, ไข่, น้ำผึ้ง",
    price: 55,
    dessertPic: DessertPic.pancake,
  ),
  DessertMenu(
    name: "เครปเค้ก",
    type: DessertType.bakery,
    component: "แป้งเครป, ครีมสด, ซอสสตรอว์เบอร์รี่",
    price: 120,
    dessertPic: DessertPic.crepeCake,
  ),
  DessertMenu(
    name: "ขนมถ้วย",
    type: DessertType.thaiDessert,
    component: "แป้ง, น้ำตาล, กะทิ",
    price: 25,
    dessertPic: DessertPic.khanomTuay,
  ),
  DessertMenu(
    name: "บานอฟฟี่",
    type: DessertType.bakery,
    component: "กล้วย, ครีม, คาราเมล, แครกเกอร์",
    price: 90,
    dessertPic: DessertPic.banoffee,
  ),
];
