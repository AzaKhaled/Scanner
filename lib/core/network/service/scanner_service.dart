import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:scaner/core/models/scan_result.dart';

class ScannerService {
  static const String _apiKey = 'AIzaSyClAocXnRTrTEaM1iBQjwZ7iApicCZdCzw';
  static const String _url =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-latest:generateContent?key=$_apiKey';

  Future<ImageAnalysisResult> analyzeImage(File image) async {
    debugPrint("🚀 ScannerService: بدء قراءة الصورة...");
    final bytes = await image.readAsBytes();
    final base64Image = base64Encode(bytes);
    debugPrint(
      "💾 ScannerService: تم تحويل الصورة إلى base64 (${bytes.length} bytes)",
    );
    final prompt = '''
You are an AI specialized ONLY in analyzing images of mobile applications and websites.

Your tasks are STRICTLY:

1. Determine whether the image is from:
   - A mobile application
   - A website
   - An app icon or shortcut
   - Not related to apps or websites

2. If the image is an app icon or shortcut:
   - Identify the app name if clearly visible.
   - Briefly describe what the app is used for.
   - Generate a direct link to open or download the app:
       * For Android, use Google Play Store
       * For iOS, use App Store
       * If multiple platforms possible, provide both
   - Do NOT describe colors, shapes, or icon design.

3. If the image is a screenshot from INSIDE an app or a website:
   - Clearly state whether it is from a MOBILE APP or a WEBSITE.
   - Describe what is visible on the screen (texts, images, main elements).
   - Explain what this screen represents or is used for.
   - If a URL is visible on screen (browser bar, tabs), return it as "link".
   - Do NOT guess features not shown.

4. If the image is NOT related to an app or website:
   - Return exactly:
     {
       "type": "unknown",
       "app_name": "",
       "description": "This image is not related to a mobile application or website.",
       "link": ""
     }

STRICT RULES:
- Always return ONLY valid JSON.
- Do NOT add extra text or formatting.
- Focus ONLY on what is visible in the image.

Return this exact JSON format:
- "type" = "app", "website", or "unknown"
- "app_name" = name of the app if visible, else empty
- "description" = short description of what is shown or what app/site does
- "link" = URL to open the app (Play Store / App Store) or website if visible

{
  "type": "app | website | unknown",
  "app_name": "",
  "description": "",
  "link": ""
}

''';

    final body = {
      "contents": [
        {
          "parts": [
            {"text": prompt},
            {
              "inlineData": {"mimeType": "image/jpeg", "data": base64Image},
            },
          ],
        },
      ],
    };

    debugPrint("🌐 ScannerService: Sending request to Gemini API...");
    debugPrint("🔗 URL: $_url");
    final response = await http.post(
      Uri.parse(_url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      debugPrint('❌ ScannerService: AI request failed: ${response.body}');

      if (response.statusCode == 429) {
        throw Exception(
          'You have exceeded the allowed number of requests. Please wait a minute and try again ⏳',
        );
      }

      throw Exception('AI request failed: ${response.statusCode}');
    }

    debugPrint("✅ ScannerService: Received response from Gemini API");

    final decoded = jsonDecode(response.body);
    if (decoded['candidates'] == null || decoded['candidates'].isEmpty) {
      throw Exception('AI response empty');
    }

    final textPart = decoded['candidates'][0]['content']['parts'];
    if (textPart == null || textPart.isEmpty || textPart[0]['text'] == null) {
      throw Exception('AI response invalid format');
    }

    var text = textPart[0]['text'];
    debugPrint("💬 ScannerService: AI Response Text: $text");

    text = text.replaceAll('```json', '').replaceAll('```', '').trim();

    final jsonResult = jsonDecode(text);
    debugPrint("✅ ScannerService: Parsed result successfully");

    return ImageAnalysisResult.fromJson(jsonResult);
  }
}
