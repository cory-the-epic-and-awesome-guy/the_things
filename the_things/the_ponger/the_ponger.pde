Ball b;
Paddle p1;
Paddle p2;
Manager john;

float gravity, bouncity;
int midX, midY;
int timer;
int state;
int rtw;
boolean isUp1, isDown1;
boolean isUp2, isDown2;
boolean isSpace;
color c1, c2;

void setup(){
  size(800,400);
  background(0);
  noStroke();
  gravity = 0.00;
  bouncity = 1;
  midX = width/2;
  midY = height/2;
  timer = 60;
  state = 0;
  rtw = 8;
  c1 = color(255);
  c2 = color(255);
  b = new Ball(midX,midY,serve(5),serve(3),10);
  p1 = new Paddle(20,midY,4,10,100,c1);
  p2 = new Paddle(width-20,midY,4,10,100,c2);
  john = new Manager();
}

void draw(){
  if (state == 0) {
    doMenu();
  } else if (state == 1) {
    doGame();
  } else if (state == 2) {
    doWin();
  }
  if (timer > 0) {
    timer -= 1;
  }
  if (isUp1 && isDown1 && isUp2 && isDown2 && isSpace) {
    isSpace = false;
    reset(b,p1,p1,john);
    john.cd1 = 12;
    john.cd2 = 12;
    state = 0;
  }
}

void doMenu(){
  background(0);
  john.setSettings(isUp1,isDown1,isUp2,isDown2);
  john.render();
  if (isSpace) {
    state = 1;
  }
}

void doGame(){
  background(0);
  doJohn();
  doPaddles();
  if (timer <= 0) {
    doBall();
  } else {
    b.render();
  }
  if (john.score1 == rtw || john.score2 == rtw) {
    background(0);
    john.render();
    timer = 100;
    state = 2;
  }
}

void doWin(){
  if (john.score1 > john.score2) {
    textSize(50);
    textAlign(CENTER);
    text("WIN",midX*0.5,midY);
  } else if (john.score1 < john.score2) {
    textSize(50);
    textAlign(CENTER);
    text("WIN",midX*1.5,midY);
  }
  if (timer == 0) {
    reset(b,p1,p1,john);
    state = 0;
  }
}

void doJohn(){
  background(0);
  john.render();
  john.doScore(b,p1,p2);
}

void doBall(){
  b.move(gravity);
  b.edgeCase(bouncity);
  b.render();
}

void doPaddles(){
  p1.move(isUp1,isDown1);
  p1.bounce(b);
  p1.render();
  p2.move(isUp2,isDown2);
  p2.bounce(b);
  p2.render();
}

void reset(Ball ball){
  ball.x = midX;
  ball.y = midY;
  ball.vx = serve(5);
  ball.vy = serve(3);
  timer = 50;
}
void reset(Ball ball, Paddle pad1, Paddle pad2, Manager m){
  ball.x = midX;
  ball.y = midY;
  ball.vx = serve(5);
  ball.vy = serve(3);
  pad1.y = midY;
  pad2.y = midY;
  m.score1 = 0;
  m.score2 = 0;
}

float serve(float speed){
  if (random(0,2) >= 1) {
    return speed;
  } else {
    return -speed;
  }
}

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
