import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/qibla_model.dart';

class QiblaService {
  static const String _base = 'https://api.aladhan.com/v1/qibla';

  Future<QiblaDirection> fetchQibla(double latitude, double longitude) async {
    final uri = Uri.parse('$_base/$latitude/$longitude');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat arah kiblat (${response.statusCode})');
    }

    final Map<String, dynamic> jsonBody = json.decode(response.body);
    return QiblaDirection.fromMap(jsonBody);
  }
}
