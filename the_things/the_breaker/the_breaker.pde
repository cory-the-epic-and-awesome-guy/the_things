Ball b;
Paddle p1;
Manager john;
ArrayList<Brick> bricks;

float gravity, bouncity;
int midX, midY;
int timer;
int state;
int score, combo;
int lives, startLives;
int level;
boolean isUp1, isDown1;
boolean isUp2, isDown2;
boolean isSpace;
color c1;

void setup(){
  size(800,400);
  background(0);
  noStroke();
  gravity = 0.00;
  bouncity = 1;
  midX = width/2;
  midY = height/2;
  state = 0;
  score = 0;
  combo = 0;
  startLives = 3;
  lives = startLives;
  level = 0;
  c1 = color(255);
  b = new Ball(midX,midY,-5,serve(2),10);
  p1 = new Paddle(20,midY,4,10,100,c1);
  john = new Manager();
  bricks = new ArrayList<>();
}

void draw(){
  if (state == 0) {
    doMenu();
  } else if (state == 1) {
    doGame();
  } else if (state == 2) {
    doLOSER();
  }
  if (timer > 0) {
    timer -= 1;
  }
  if (isUp1 && isDown1 && isUp2 && isDown2 && isSpace) {
    isSpace = false;
    reset(b,p1);
    john.cd1 = 30;
    john.cd2 = 30;
    level = 1;
    state = 0;
    combo = 0;
  }
  if (bricks.size() <= 0 && state == 1) {
    lives += combo;
    reset(b);
    level += 1;
    levelset(level);
  }
}

void doMenu(){
  background(0);
  john.setSettings(isUp1,isDown1,isUp2,isDown2);
  level = 0;
  john.render();
  while (bricks.size() > 0) {
    bricks.remove(0);
  }
  if (isSpace) {
    score = 0;
    timer = 60;
    state = 1;
  }
}

void doGame(){
  background(0);
  doJohn();
  doPaddle();
  doBricks();
  if (timer <= 0) {
    doBall();
  } else {
    b.render();
  }
}

void doLOSER(){
  background(0);
  doJohn();
  if (timer <= 0) {
    state = 0;
  }
}

void doJohn(){
  john.render();
  john.doHarm(b, p1);
}

void doBall(){
  b.collide(p1);
  b.move(gravity);
  b.edgeCase(bouncity);
  b.render();
}

void doPaddle(){
  p1.move(isUp1,isDown1);
  p1.render();
}

void doBricks(){
  for (int i = 0; i < bricks.size(); i++) {  // check collisions
    b.collide(bricks.get(i));
  }
  for (int i = bricks.size()-1; i >= 0; i--) {  // remove dead bricks
    if (bricks.get(i).hp <= 0) {
      score += combo;
      bricks.remove(i);
    }
  }
  for (int i = 0; i < bricks.size(); i++) { // draw survivors
    bricks.get(i).render();
  }
}

void levelset(int l){
  for (int j = 600; j < width; j += 25) {
    for (int i = 40; i < height; i += 65) {
      bricks.add(new Brick(j,i,20,60,l));
    }
  }
}

void reset(Ball ball){
  ball.x = midX;
  ball.y = midY;
  ball.vx = -5;
  ball.vy = serve(2);
  bouncity = 1;
  combo = 0;
  timer = 50;
}
void reset(Ball ball, Paddle pad1){
  ball.x = midX;
  ball.y = midY;
  ball.vx = -5;
  ball.vy = serve(2);
  bouncity = 1;
  combo = 0;
  pad1.y = midY;
}

float serve(float speed){
  if (random(0,2) >= 1) {
    return speed;
  } else {
    return -speed;
  }
}

// old recycled keysetter //

//the following code is (mostly) stolen from the internet, fair use baby!
void keyPressed() {
  setMove(keyCode, true);
}

void keyReleased() {
  setMove(keyCode, false);
}

boolean setMove(int k, boolean b) {
  switch (k) {
  case 'W':
    return isUp1 = b;

  case 'S':
    return isDown1 = b;
    
  case ' ':
    return isSpace = b;
    
  case UP:
    return isUp2 = b;
    
  case DOWN:
    return isDown2 = b;
    
  default:
    return b;
  }
}
