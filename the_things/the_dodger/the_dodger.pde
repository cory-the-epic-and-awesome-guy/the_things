Player bobert;

float midX, midY;
float pMax, pAcc, pDec;
float gravity;
boolean isUp, isDown, isLeft, isRight;

void setup(){
  size(800,400);
  midX = width/2;
  midY = height/2;
  pMax = 5;
  pAcc = 1;
  pDec = 0.5;
  gravity = 0.3;
  bobert = new Player(midX,midY,20);
}

void draw(){
  background(0);
  bobert.move(isUp,isDown,isLeft,isRight);
  bobert.render();
}

boolean xor(boolean a, boolean b){
  if (a == b) {
    return true;
  } else {
    return false;
  }
}

// keysetter below //

void keyPressed(){
  setKey(keyCode, true);
}

void keyReleased(){
  setKey(keyCode, false);
}

void setKey(int k, boolean b){
  switch (k) {
    case 'W':
      isUp = b;
      break;
    case 'S':
      isDown = b;
      break;
    case 'A':
      isLeft = b;
      break;
    case 'D':
      isRight = b;
      break;
  }
}
