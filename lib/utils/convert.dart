import 'dart:typed_data' show Uint8List;
import 'dart:convert' show jsonDecode, jsonEncode, utf8;


/// Helper JSON utility
final class JsonConvert {
  static Map<String, dynamic> decode(Uint8List bytes) {
    return jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
  }

  static Uint8List encode(Map<String, dynamic> json) {
    return Uint8List.fromList(jsonEncode(json).codeUnits);
  }
}
