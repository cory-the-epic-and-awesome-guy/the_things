int x; 
int y; 
int direction;

void setup() {
  size(800, 400); 
  background(125);
  
  frameRate(2000); 
  x = width / 2;
  y = height / 2;
}

void draw() {
  stroke(0); //<>//
  direction = (int) random(0, 4);
  
  if (direction == 0) {
    x -= 1;
    if (mouseX < x) {
      x -= 1;
    }
  }
  if (direction == 1) {
    x += 1;
    if (mouseX > x) {
      x += 1;
    }
  }
  if (direction == 2) {
    y -= 1;
    if (mouseY < y) {
      y -= 1;
    }
  }
  if (direction == 3) {
    y += 1;
    if (mouseY > y) {
      y += 1;
    }
  }
    point(x, y);
}
//how do i do an "if mouse pressed"?
