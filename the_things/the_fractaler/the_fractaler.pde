float midX, midY;
long seed;
int timer;

void setup(){
  size(800,600);
  midX = width/2;
  midY = height/2;
  background(0);
  stroke(50);
  timer = 0;
  seed = (int) random(2^128);
}

void draw(){
  if (timer < 20) {
    background(0);
    randomSeed(seed);
    coral(timer, 150, 3*PI/2, midX, midY+200);
    timer++;
    delay(50);
  }
}

void keyPressed(){
  background(0);
  seed = (int) random(2^128);
  timer = 0;
}

void mousePressed(){
  float angle = random(TAU);
  coral(16, 50, angle, mouseX, mouseY);
  if (coin()) {
    angle = random(TAU);
    coral(16, 50, angle, mouseX, mouseY);
  }
  if (coin()) {
    angle = random(TAU);
    coral(16, 50, angle, mouseX, mouseY);
  }
}

void coral(int depth, float size, float angle, float x, float y){
  if (depth <= 0) {
    ellipse(x, y, size, size);
  } else {
    ellipse(x, y, size, size);
    if (coin()) {
      float offset = random(-PI/3,PI/3);
      coral(depth-1, size/1.5, angle+offset, x+(size*cos(angle)/1.5), y+(size*sin(angle)/1.5));
      coral(depth-1, size/1.5, angle-offset, x+(size*cos(angle)/1.5), y+(size*sin(angle)/1.5));
    } else {
      coral(depth-1, size/1.5, angle+random(-0.5,0.5), x+(size*cos(angle)/1.5), y+(size*sin(angle)/1.5));
    }
  }
}

boolean coin(){
  return (int) random(2) == 1;
}
