class Player {
  float x, y;
  float vx,vy;
  float mx, my;
  int state;
  int size;
  
  Player(float xPos, float yPos, int sizePos){
    x = xPos;
    y = yPos;
    vx = 0;
    vy = 0;
    state = 0;
    size = sizePos;
  }
  
  void move(boolean up, boolean down, boolean left, boolean right){
    float fall = 1;
    // accelerations //
    if (up && state == 0) {
      state = 1;
      vy -= 5;
    }
    if (down) {
      fall = 2;
    }
    if (left && !(vx <= -pMax)) {
      vx -= pAcc;
    }
    if (right && !(vx >= pMax)) {
      vx += pAcc;
    }
    // deccelerations //
    // x dec
    if (vx > -pDec && vx < pDec) {
      vx = 0;
    }
      if (vx > pMax) {
        vx -= pDec;
      }
    if (vx > 0 && xor(right,left)) {
      vx -= pDec;
    }
      if (vx < -pMax) {
        vx += pDec;
      }
    if (vx < 0 && xor(right,left)) {
      vx += pDec;
    }
    // y dec
    if (state == 1) {
      vy += gravity*fall;
    }
    if (y >= height-size/2) {
      state = 0;
    }
    // move it //
    x += vx;
    y += vy;
    // keep it in //
    x = constrain(x,size/2,width-size/2);
    y = constrain(y,size/2,height-size/2);
  }
  
  void render(){
    rect(x-(size/2),y-(size/2),size,size);
  }
}
