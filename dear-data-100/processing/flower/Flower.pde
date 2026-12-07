import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Locale;

boolean paused = false;//press p to pause

Petal[] outerPetals;
Petal[] innerPetals;
int petalCount=22;
int currentObservation = 0;

int visibleInnerPetals = 0;
int visibleOuterPetals = 0;

int nextObservation = 0;
int nextChangeFrame;


//Flower configuration
float outerPetalLength=290;//actually use these variables to the ones used in the class calls
float outerPetalWidth=80;
float innerPetalLength=210;
float innerPetalWidth=60;
float petalDistance=22.5;

//animation variables
boolean bloomAnimation = true;
float bloomTime = 0;
float playbackSpeed = 2.0; //   -----------animation speed---------

//mouse drag sensitivity
float sensitivityX=0.005;
float sensitivityY=0.005;
float sensitivityZ=10;
float rotX;
float rotY;
float rotZ=0.1;
boolean axes=false;

//center colour
color currentCentreColour;




//====================================setup=====================================================


void setup() {
  size(700, 700, P3D);
  colorMode(HSB, 360, 100, 100, 100);
  currentCentreColour = color(45, 90, 100, 100);
  smooth(8);
  loadGlassesData();
  outerPetals = new Petal[petalCount];
  for (int i = 0; i < outerPetals.length; i++) {
    outerPetals[i] = new Petal(outerPetalWidth, outerPetalLength, "Other");
  }

  int innerPetalCount = petalCount / 2;
  innerPetals = new Petal[innerPetalCount];
  for (int i = 0; i < innerPetals.length; i++) {
    innerPetals[i] =
      new Petal(innerPetalWidth, innerPetalLength, "Other");
  }
  frameRate(60);
  nextObservation = 0;
  nextChangeFrame = frameCount + 30;
}





//=======================================drawloop===========================================



void draw() {
  background(20);

  lights();

  translate(width/2, height/2);


  pushMatrix();

  rotateX(rotX);
  rotateY(rotY);
  rotateZ(rotZ);
  rotateOnZ();
  draw3DFlower();
  drawAxes(700);
  popMatrix();


  advanceTimeline();

  if (bloomAnimation) {
    bloomTime += 0.005;
  }
}

//===========================functions===============================================

void draw3DFlower() {
  for (int i = 0; i < visibleOuterPetals; i++) {
    float bloomPulse = bloomAnimation ? map(noise(bloomTime + i * 0.07), 0, 1, -3, 3): 0;
    float angle =TWO_PI*i/petalCount;
    float petalTilt=-10+5*sin(angle*2);//control how steep the cone of the flower is


    pushMatrix();
    rotateZ(angle);
    translate(0, -petalDistance, 0);
    rotateX(radians(petalTilt+bloomPulse));
    outerPetals[i].render();

    popMatrix();
  }

  int innerPetalCount= petalCount/2;

  for (int i = 0; i < visibleInnerPetals; i++) {
    float bloomPulse = bloomAnimation
      ? map(noise(bloomTime + 10 + i * 0.07), 0, 1, -3, 3)
      : 0;
    float angle =TWO_PI * i / innerPetalCount + PI/petalCount;
    float petalTilt=-25+3*sin(angle*2);


    pushMatrix();
    rotateZ(angle);
    translate(0, -petalDistance, 18);
    rotateX(radians(petalTilt+bloomPulse));
    innerPetals[i].render();
    popMatrix();
  }
  drawFlowerCentre();
}







void updateFlowerColour() {
  int innerCount = innerPetals.length;
  int totalPetals = innerCount + outerPetals.length;

  String glassType = observationValue(currentObservation, "Type");
  currentCentreColour = centreColourForType(glassType);
  if (currentObservation < innerCount) {
    innerPetals[currentObservation]
      .setFrameColour(getFrameColour(currentObservation));
    currentCentreColour = centreColourForType(glassType);
    visibleInnerPetals = currentObservation + 1;
  } else if (currentObservation < totalPetals) {
    int outerIndex = currentObservation - innerCount;
    outerPetals[outerIndex].setFrameColour(getFrameColour(currentObservation));
    currentCentreColour = centreColourForType(glassType);
    visibleOuterPetals = outerIndex + 1;
  } else {
    int petalIndex = (currentObservation - totalPetals) % totalPetals;
    String frameColour = getFrameColour(currentObservation);

    if (petalIndex < innerCount) {
      innerPetals[petalIndex].setFrameColour(frameColour);
    } else {
      int outerIndex = petalIndex - innerCount;
      outerPetals[outerIndex].setFrameColour(frameColour);
    }
  }
}






color centreColourForType(String glassType) {
  String type = glassType.trim().toLowerCase();

  if (type.equals("sunglasses")) {
    return color(0, 0, 22, 100);       // grey-black
  }

  if (type.equals("regular")) {
    return color(0, 0, 100, 45);       // translucent white
  }

  if (type.equals("tinted")) {
    return color(215, 25, 55, 85);     // smoky blue-grey
  }
  if (type.equals("coloured")) {
    return color(290, 80, 85, 100); // vivid violet
  }

  if (type.equals("red")) {
    return color(0, 85, 85, 100);
  }

  if (type.equals("blue")) {
    return color(215, 75, 90, 100);
  }

  return color(45, 90, 100, 100);      // fallback: gold
}





void advanceTimeline() {
  if (nextObservation >= glassesData.getRowCount()) {
    return;
  }

  if (frameCount < nextChangeFrame) {
    return;
  }

  currentObservation = nextObservation;
  updateFlowerColour();
  printCurrentObservation();

  int previousObservation = nextObservation;
  nextObservation++;

  if (nextObservation < glassesData.getRowCount()) {
    float gapHours =
      (observationTimes[nextObservation]
      - observationTimes[previousObservation]) / 3600000.0f;

    int framesToWait = round((gapHours * 12) / playbackSpeed);

    int minFrames = max(1, round(20 / playbackSpeed));
    int maxFrames = max(minFrames, round(180 / playbackSpeed));

    framesToWait = constrain(framesToWait, minFrames, maxFrames);

    nextChangeFrame = frameCount + max(1, round(30 / playbackSpeed));
  }
}




void drawFlowerCentre() {


  noStroke();
  fill(currentCentreColour);
  sphereDetail(24);
  sphere(35);
}




// mouse to turn 3d flower

void mouseDragged() {
  rotY+=((mouseX-pmouseX)*sensitivityX);
  rotX+=-((mouseY-pmouseY)*sensitivityY);
}

void rotateOnZ() {
  if (keyPressed) {
    if (key=='z' ||key=='Z') {
      rotZ+=(radians(sensitivityZ));
    }
  }
}

//code below toggles axes on/off when spacebar is pressed the ohter key pressed functions within are b for bloom animation
// and p fpr pause petal generation. BAove this Z is for rotate on z axis

void keyPressed() {
  if (key == ' ') {
    axes = !axes;
  }

  if (key == 'b' || key == 'B') {
    bloomAnimation = !bloomAnimation;
  }

  if (key == 'p' || key == 'P') {
    paused = !paused;

    if (paused) {
      noLoop();
    } else {
      loop();
    }
  }
}



void drawAxes(float lenAxes) {
  if (!axes) {
    return;
  }
  pushStyle();

  colorMode(RGB);
  strokeWeight(3);

  // X axis
  stroke(255, 0, 0);
  line(0, 0, 0, lenAxes, 0, 0);

  // Y axis
  stroke(0, 255, 0);
  line(0, 0, 0, 0, lenAxes, 0);

  // Z axis
  stroke(0, 0, 255);
  line(0, 0, 0, 0, 0, lenAxes);

  popStyle();
}
// end of axes toggle and drawing
