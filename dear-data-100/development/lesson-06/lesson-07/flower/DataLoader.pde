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
