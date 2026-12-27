enum Exercise {
  tennis('Tennis', 'tennis.jpg', 460),
  cardio('Cardio', 'cardio.jpg', 660),
  running('Running', 'running.png', 460),
  volleyball('Volleyball', 'volleyball.jpg', 360),
  football('Football', 'football.jpg', 600),
  cycling('Cycling', 'cycling.jpg', 600);

  const Exercise(this.label, this._file, this.caloriesPerHour);

  final String label;
  final String _file;
  final int caloriesPerHour;

  String get image => 'assets/images/$_file';

  double caloriesFor(int minutes) => caloriesPerHour * minutes / 60;
}
