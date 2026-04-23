import 'package:google_generative_ai/google_generative_ai.dart';

class GrammarService {
  final model = GenerativeModel(
    model: 'gemini-3.1-flash-lite-preview',
    apiKey: 'AIzaSyCvHKuT53w0x2sX2tZhOrEGNpJTEOOckq0',
  );

  Future<String> correctText(String text) async {
    final prompt =
        """
Correct the grammar and spelling of the following text.
Keep the same meaning.
Return only the corrected text.

Text:
$text
""";

    final response = await model.generateContent([Content.text(prompt)]);

    return response.text ?? "Error occurred";
  }
}
