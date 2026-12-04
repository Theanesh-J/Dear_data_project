class Petal {
  float w;
  float len;
  color petalColour;

  int lengthSteps = 24;
  int widthSteps = 12;
  float bendHeight = 30;
  float cupDepth = 25;

  Petal(float w, float len, String frameColour) {
    this.w = w;
    this.len = len;
    this.petalColour = colourFromFrame(frameColour);
  }

  void setFrameColour(String frameColour) {
    petalColour = colourFromFrame(frameColour);
  }

  void setPetalColour(color newColour) {
    petalColour = newColour;
  }


  void render() {
    noStroke();
    fill(petalColour);

    for (int row = 0; row < lengthSteps; row++) {
      float t1 = row / (float) lengthSteps;
      float t2 = (row + 1) / (float) lengthSteps;

      beginShape(QUAD_STRIP);

      for (int col = 0; col <= widthSteps; col++) {
        float u = map(col, 0, widthSteps, -1, 1);
        addPetalVertex(t1, u);
        addPetalVertex(t2, u);
      }

      endShape();
    }
  }

  void addPetalVertex(float t, float u) {
    float shape = pow(sin(PI * t), 0.8);

    float x = u * (w / 2) * shape;
    float y = -len * t;

    float arch = bendHeight * sin(PI * t);
    float cup = cupDepth * u * u * sin(PI * t);

    float twist = 12 * u * t;
    float lean = 18 * sin(PI * t) * t;

    x += lean;
    float z = arch + cup + twist;

    vertex(x, y, z);
  }

  color colourFromFrame(String frameColour) {
    String key = frameColour.trim().toLowerCase();

    if (key.equals("black")) return color(300, 35, 45, 90);
    if (key.equals("blue")) return color(215, 75, 90, 90);
    if (key.equals("brown") || key.equals("turtle shell")) return color(25, 65, 55, 90);
    if (key.equals("gold") || key.equals("yellow")) return color(48, 90, 95, 90);
    if (key.equals("green")) return color(120, 70, 75, 90);
    if (key.equals("orange")) return color(30, 90, 95, 90);
    if (key.equals("pink")) return color(330, 70, 95, 90);
    if (key.equals("purple")) return color(280, 65, 85, 90);
    if (key.equals("red")) return color(0, 85, 85, 90);
    if (key.equals("silver") || key.equals("grey") || key.equals("transparent")) {
      return color(0, 5, 78, 90);
    }

    return color(310, 65, 95, 90);
  }
}
