import 'dart:developer';

import 'package:googleapis_auth/auth_io.dart';

import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;


class GetServerKey {
  static Future<String> getServerKeyToken() async {
    final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];

    final client = await clientViaServiceAccount(
      ServiceAccountCredentials.fromJson(await loadServiceAccount()),
      scopes,
    );

    final accessServerKey = client.credentials.accessToken.data;
    log("\n$accessServerKey\n");
    
    return accessServerKey;
  }
}

Future<Map<String, dynamic>> loadServiceAccount() async {
  final jsonString = await rootBundle.loadString('assets/keys/firebase_admin.json');
  return jsonDecode(jsonString);
}
