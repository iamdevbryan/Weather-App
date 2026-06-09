DateTime displayTime(int timezoneOffset) {
  DateTime timeNow = DateTime.now().toUtc();
  return timeNow.add(Duration(seconds: timezoneOffset));
}

const List<String> days = [
  "Monday",
  "Tuesday",
  "Wednesday",
  "Thursday",
  "Friday",
  "Saturday",
  "Sunday",
];
