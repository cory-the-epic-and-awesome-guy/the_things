class Ball {
  float x, y;
  float vx, vy;
  int s;
  color c;
  
  Ball(float xPos, float yPos, float xVel, float yVel, int size){
    x = xPos;
    y = yPos;
    vx = xVel;
    vy = yVel;
    s = size/2;
    c = color(255);
  }
  // paddle collider //
  void collide(Paddle p){
    if (x == constrain(x, (p.x-p.w/2)-s, (p.x+p.w/2)+s) && y == constrain(y, (p.y-p.h/2)-s, (p.y+p.h/2)+s)) {
      x -= vx;                                           // am i touching?
      y -= vy;                                          // if i am, back up one step.
      if (abs(p.h*(x-p.x)) >= abs(p.w*(y-p.y))) {      // which side am i on?
        vx *= -1;                                     // if i'm horizontal, bounce x
      } else {
        vy *= -1;                                   // otherwise, bounce y
      }
      vy += (y-p.y)/10;                           // then do the special paddle momentum thing
      combo = 0;                                 // reset combo
    }
  }
  // brick collider //
  void collide(Brick p){
    if (x == constrain(x, (p.x-p.w/2)-s, (p.x+p.w/2)+s) && y == constrain(y, (p.y-p.h/2)-s, (p.y+p.h/2)+s)) {
      x -= vx;                                           // am i touching?
      y -= vy;                                          // if i am, back up one step.
      if (abs(p.h*(x-p.x)) >= abs(p.w*(y-p.y))) {      // which side am i on?
        vx *= -1;                                     // if i'm horizontal, bounce x
      } else {
        vy *= -1;                                   // otherwise, bounce y
      }
      p.hp -= 1;                                  // then tell the brick it's hit
      combo += 1;                                // increase combo
    }
  }
  void move(float gravity){  // moves the ball, plus gravity!
    vy = vy+gravity;
    x += vx;
    y += vy;
  }
  void edgeCase(float bounce){   // check 4 edgez homie
    if (y>height-s || y<s) {
      vy = -bounce*vy;
    }
    if (x>width-s) {
      vx *= -1;
      bouncity += 0.001;
    }
    x = constrain(x,s,width-s);
    y = constrain(y,s,height-s);
  }
  void render(){     //DRAW!
    fill(c);
    rect(x-s,y-s,2*s,2*s);
  }
}
