Table glassesData;
long[] observationTimes;

void loadGlassesData() {
  glassesData = loadTable(
    "Dear -Data-Glasses - Sheet1-5.csv",
    "header"
    );
   loadObservationTimes();

  println("Observation rows: " + glassesData.getRowCount());

  if (glassesData.getRowCount() > 0) {
    println("First frame colour: " + getFrameColour(0));
  }
}
String getFrameColour(int rowIndex) {
  TableRow row = glassesData.getRow(rowIndex);
  return row.getString("Colour");
}

String observationValue(int rowIndex, String columnName) {
  return glassesData.getRow(rowIndex).getString(columnName).trim();
}

void printCurrentObservation() {
  println(
    currentObservation + ": "
    + observationValue(currentObservation, "Date") + " "
    + observationValue(currentObservation, "Time")
    + " | "
    + observationValue(currentObservation, "Colour")
    + " | "
    + observationValue(currentObservation, "Shape")
    + " | "
    + observationValue(currentObservation, "Frame Style")
    + " | "
    + observationValue(currentObservation, "Type")
    + " | "
    + observationValue(currentObservation, "Location")
    );
}

void loadObservationTimes() {
  observationTimes = new long[glassesData.getRowCount()];

  SimpleDateFormat parser =
    new SimpleDateFormat("dd MMM yyyy h:mm a", Locale.ENGLISH);
  parser.setLenient(false);

  for (int i = 0; i < glassesData.getRowCount(); i++) {
    String timestamp =
      observationValue(i, "Date") + " " + observationValue(i, "Time");

    try {
      observationTimes[i] = parser.parse(timestamp).getTime();
    } catch (ParseException e) {
      println("Could not parse timestamp in row " + i + ": " + timestamp);
      observationTimes[i] = (i == 0) ? 0 : observationTimes[i - 1];
    }
  }
}
