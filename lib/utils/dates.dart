const _days = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday', //
];
const shortDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'January', 'February', 'March', 'April', 'May', 'June', //
  'July', 'August', 'September', 'October', 'November', 'December',
];

/// Date format used in storage keys: yyyymmdd.
String dateKey(DateTime date) =>
    '${date.year}'
    '${date.month.toString().padLeft(2, '0')}'
    '${date.day.toString().padLeft(2, '0')}';

/// Example: "Sunday, 27 December".
String formatDate(DateTime date) =>
    '${_days[date.weekday - 1]}, ${date.day} ${_months[date.month - 1]}';

/// The seven days of the week containing [date], Monday to Sunday.
List<DateTime> weekOf(DateTime date) => [
  for (var i = 1; i <= 7; i++)
    DateTime(date.year, date.month, date.day - date.weekday + i),
];
