import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  static Future<String> getQuote() async {
    try {
      final res = await http.get(
        Uri.parse(
          'https://raw.githubusercontent.com/ceyyteaa/mood_spark_quotes/refs/heads/main/quotes.json',
        ),
      );

      final List data = json.decode(res.body);
      data.shuffle();

      return data.first['text'];
    } catch (_) {
      return 'Your feelings matter today 🤍';
    }
  }
}
