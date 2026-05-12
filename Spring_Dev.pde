PImage rose;

PImage bee;

PImage hive;

float pollen = 0;

float honey = 0;

float[] roseX = new float[6];

float[] roseY = new float[6];

void setup() {

  roseVar();

  noSmooth();

  fullScreen();

  hive = loadImage("Hive.png");

  bee = loadImage("Bee.png");
}

void draw() {
  background(#87CEEB);
  noStroke();

  //Grass
  fill(#1F8159);
  rect(0, height-height/8, width, height);

  fill(#FFFFFF);

  //Sun
  circle(200, 200, 300);

  makeRose();
  
  //Tree
  fill(#725C42);
  rect(1280,0,150,1000);
  fill(#1F8159);
  circle(1280,0,200);
  circle(1430,0,200);
  

  image(hive, 1200, 200, 200, 200);

  image(bee, mouseX-50, mouseY-30, 100, 100);


  //Bee and flower interaction
  for (int i = 0; i<6; i++) {
    if (dist(mouseX-50, mouseY-30, roseX[i], roseY[i])<100) {
      pollen = getPollen(pollen);
    }
  }

  //Text showing # of pollen
  textSize(50);
  fill(#F5bD0F);
  text("Pollen: ", 40, 400);
  text(pollen, 240, 400);

  //Hive and Bee interaction
  if ((dist(mouseX-50, mouseY-30, 1300, 300)<200) && pollen>0) {
    stroke(#FFF44F);
    strokeWeight(3);
    line(mouseX-50, mouseY-30, 1300, 300);
    pollen = deletePollen(pollen);
    honey = getPollen(honey);
  }

  //Text showing # of honey
  textSize(50);
  fill(#F5bD0F);
  text("Honey: ", 900, 100);
  text(honey, 1100, 100);

  //keeping pollen at 0;
  if (pollen<0) {
    pollen=0;
  }
  
}




//Making the rose variables
void roseVar() {
  rose = loadImage("Rose.png");
  for (int i = 1; i<6; i++) {
    roseX[i] += roseX[i-1]+200;
  }
  for (int i = 0; i<6; i++) {
    roseY[i] += random(700, 730);
  }
}


//Method to create roses in game
void makeRose() {
  for (int i = 0; i<6; i++) {
    image(rose, roseX[i], roseY[i], 300, 300);
  }
}



//parameter method to increase pollen at flowers
float getPollen(float add) {
  add += 0.05;
  return add;
}

//parameter Method to reduce pollen at hive
float deletePollen(float subtract) {
  subtract -= 0.05;
  return subtract;
}


//Coordinates
void mousePressed() {

  System.out.println(mouseX + ", "+mouseY);
}
