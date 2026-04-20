class Paddle {
  float x, y;
  float s;
  int w, h;
  color c;
  
  Paddle(float xPos, float yPos, float speed, int wide, int high, color col){
    x = xPos;
    y = yPos;
    s = speed;
    w = wide;
    h = high;
    c = col;
  }
  void move(boolean up, boolean down){
    if (up) {
      y -= s;
    }
    if (down) {
      y += s;
    }
    y = constrain(y,h/2,height-(h/2));
  }
          /// DEPRECATED ///
  /*
  boolean checkTouch(Ball b){
    if ((b.y+(b.s/2) >= y-(h/2) && b.y-(b.s/2) <= y+(h/2)) && (b.x+(b.s/2) >= x-(w/2) && b.x-(b.s/2) <= x+(w/2))) {
      return true;   //that condition up there just checks if the ball and paddle are touching. stop crying please.
    } else {
      return false;
    }
  }
  void bounce(Ball b){
    if (checkTouch(b)) {       //is the ball touching?
      b.x -= b.vx;            //nudge it out NOT recursively i did NOT try to use recursion i did NOT.
      b.vx *= -1.05;         //then reverse its velocity + boost
      b.vy += (b.y-y)/10;   //give the ball some extra velocity, as a treat.
    }
  }
  */
  void render(){
    fill(c);
    rect(x-(w/2),y-(h/2),w,h);   //DRAW!
  }
}
