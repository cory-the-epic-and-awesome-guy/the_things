class Manager {
  int score1, score2;
  int cd1, cd2;
  
  Manager(){
    score1 = 0;
    score2 = 0;
  }
  void doScore(Ball b, Paddle p1, Paddle p2){   //if it's past the paddle, you LOSE!
    if (b.x > (p2.x+(p2.w/2))+b.s) {
      score1 += 1;
      reset(b);
    }
    if (b.x < (p1.x-(p1.w/2))-b.s) {
      score2 += 1;
      reset(b);
    }
  }
  void setSettings(boolean up1, boolean down1, boolean up2, boolean down2){
    if (up1 && cd1 == 0 && gravity < 1) {
      gravity += 0.05;
      cd1 = 12;
    }
    if (down1 && cd1 == 0 && gravity > -1) {
      gravity -= 0.05;
      cd1 = 12;
    }
    if (up2 && cd2 == 0) {
      rtw += 1;
      cd2 = 12;
    }
    if (down2 && cd2 == 0 && rtw > 1) {
      rtw -= 1;
      cd2 = 12;
    }
    if (cd1 > 0) {
      cd1 -= 1;
    }
    if (cd2 > 0) {
      cd2 -= 1;
    }
  }
  void render(){   //DRAW!
    fill(150);
    if (state == 0) {
      textAlign(RIGHT);
      textSize(15);
      text("W",midX-10,midY-20);
      text("S",midX-10,midY+20);
      textSize(20);
      text(gravity,midX-10,midY);
      text("GRAVITY",midX-90,midY);
      textAlign(LEFT);
      textSize(15);
      text("UP",midX+10,midY-20);
      text("DN",midX+10,midY+20);
      textSize(20);
      text(rtw,midX+10,midY);
      text("ROUNDS TO WIN",midX+50,midY);
      text("SPACE to start",midX+10,height-10);
    }
    for (int i = 0; i < height; i += 8) {
      rect(midX,i,4,4);
      rect(midX,i+4,-4,4);
    }
    textSize(30);
    textAlign(RIGHT);
    text(score1,midX-10,25);
    textAlign(LEFT);
    text(score2,midX+10,25);
  }
}
