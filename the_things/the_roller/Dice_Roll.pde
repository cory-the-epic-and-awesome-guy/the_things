Die d1;

void setup() {
  background(0);
  size(400, 400);
  d1 = new Die(width/2, height/2, 100, 60);
  frameRate(10);
}

void draw() {
  background(0);
  d1.render();
}
void mousePressed() {
  stupid(d1,60);
}
void stupid(Die d, int dumb) {
  d.t = dumb;
  background(0);
  d.roll();
  if (dumb > 0) {
    stupid(d,dumb-1);
  }
}


//nothing works, the animation does not play
