
class Ball {
  float x, y;
  float vx, vy;
  int s;
  
  Ball(float xPos, float yPos, float xVel, float yVel, int size){
    x = xPos;
    y = yPos;
    vx = xVel;
    vy = yVel;
    s = size/2;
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
    x = constrain(x,s,width-s);
    y = constrain(y,s,height-s);
  }
  void render(){     //DRAW!
    fill(255);
    rect(x-s,y-s,2*s,2*s);
  }
}
