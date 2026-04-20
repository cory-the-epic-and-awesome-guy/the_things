float x;
float y;
float speed = 4;
float radius = 10;
float targetX;
float targetY;
float distance;
float colorRed = 0;
float colorBlue = 0;

void setup() {
  size(800, 600);
  x = width/2;
  y = height/2;
  targetX = random(30, width-30);
  targetY = random(60, height-30);
  noStroke();
  println("THE GAME HAS BEGUN! Find the hidden circle that is somewhere on the map!");
  println("When you think you've found it, press space to see how well you did! (Lower is better!)");
}

void newTarget() {
  targetX = random(30, width-30);
  targetY = random(60, height-30);
}

void draw() {
  background(245);
  
  distance = dist(x,y,targetX,targetY);

  if (keyPressed) {
    if (keyCode == LEFT || key == 'a') {
      x -= speed;
    }
    if (keyCode == RIGHT || key == 'd') {
      x += speed;
    }
    if (keyCode == UP || key == 'w') {
      y -= speed;
    }
    if (keyCode == DOWN || key == 's') {
      y += speed;
    }
  }

  x = constrain(x, radius, width - radius);
  y = constrain(y, radius, height - radius);
  
  colorRed = 255 - (distance / 2);
  colorBlue = distance / 2;
  
  fill(colorRed,0,colorBlue);
  ellipse(x, y, radius * 2, radius * 2);
  //you COULD draw the secret dot! but then it's not a secret!
  //fill(0);
  //ellipse(targetX, targetY, radius, radius);
}

void keyPressed() {
  if (key == ' ') {
    println(distance);
    newTarget();
  }
}
