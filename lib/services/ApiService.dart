import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:urban_company/utils/Utils.dart';

class ApiService {
  Future<bool> sendOtp(String num) async {
    final url = Utils.baseUrl + Utils.sendOtp;
    print("Send Otp : $url");

    final response = await http.post(Uri.parse(url), body: {"phone": num});
/*
    if (response.statusCode == 200) {
      return true;
    }*/

    return jsonDecode(response.body);
  }

  Future<bool> verifyOtp(String num, String otp) async {
    final url = Utils.baseUrl + Utils.verifyOtp;
    print("verify Otp : $url");

    final response = await http.post(
      Uri.parse(url),
      body: {"phone": num, "otp": otp},

    );

   /* if(response.statusCode==200){
      return true;
    }
*/
    return jsonDecode(response.body);
  }
}
