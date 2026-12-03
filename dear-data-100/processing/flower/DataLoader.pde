Table glassesData;

void loadGlassesData() {
  glassesData = loadTable(
    "Dear -Data-Glasses - Sheet1-5.csv",
    "header"
    );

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
color frameColourForObservation(int rowIndex) {
  String value = getFrameColour(rowIndex).trim().toLowerCase();

  if (value.equals("black")) return color(285, 45, 22, 90);
  if (value.equals("gold")) return color(48, 80, 90, 90);
  if (value.equals("turtle shell")) return color(24, 68, 46, 90);
  if (value.equals("transparent")) return color(190, 8, 90, 45);
  if (value.equals("silver")) return color(210, 8, 72, 90);
  if (value.equals("red")) return color(0, 80, 90, 90);
  if (value.equals("blue")) return color(215, 85, 85, 90);
  if (value.equals("brown")) return color(25, 75, 48, 90);
  if (value.equals("yellow")) return color(55, 95, 100, 90);
  if (value.equals("green")) return color(125, 75, 70, 90);
  if (value.equals("grey")) return color(0, 0, 58, 90);
  if (value.equals("purple")) return color(280, 75, 80, 90);
  if (value.equals("orange")) return color(28, 90, 95, 90);
  if (value.equals("pink")) return color(330, 65, 95, 90);

  return color(0, 0, 35, 90); // Other or an unrecognized value
}
