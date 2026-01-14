import 'dart:math';


class Extra {
  String title = "";
  String msg = "";

  Extra({required this.title, required this.msg});
  Extra.empty({this.title = "", this.msg = ""});
  Extra.random() {
    final Random rand = Random();
    final x = rand.nextInt(10000);
    title = "Title $x";
    msg = "Message $x";
  }

  Map<String, dynamic> toMap() {
    return {"title": title, "msg": msg};
  }

  static Extra fromMap(Map<String, dynamic> map) {
    return Extra(
      title: map["title"] ?? "",
      msg: map["msg"] ?? ""
    );
  }

}
