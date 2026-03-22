import 'dart:convert';
import 'package:http/http.dart';
import 'package:intl/intl.dart';

class WorldTime {
  String location;
  String? time;
  String flag;
  String url;
  bool? isDaytime;

  WorldTime({ required this.location, required this.flag, required this.url });

  Future<void> getTime() async {
    try {
      var uri = Uri.parse('https://timeapi.io/api/Time/current/zone?timeZone=$url');
      Response response = await get(uri);
      Map data = jsonDecode(response.body);

      String datetime = data['dateTime'];
      DateTime now = DateTime.parse(datetime);

      isDaytime = now.hour > 6 && now.hour < 20 ? true : false;
      // format time
      time = DateFormat.jm().format(now);

    } catch (e) {
      time = 'could not get time data';
    }
  }
}