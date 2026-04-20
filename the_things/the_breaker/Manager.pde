class Manager {
  int cd1, cd2;
  
  Manager(){
    cd1 = 6;
    cd2 = 6;
  }
  void doHarm(Ball b, Paddle p1){   //if it's past the paddle, you LOSE A LIFE!
    if (b.x < (p1.x-(p1.w/2))-b.s) {
      lives -= 1;
      reset(b);
      timer = 30;
    }
    if (lives <= 0) {
      lives = startLives;
      state = 2;
      timer = 90;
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
    if (up2 && cd2 == 0 && startLives < 99) {
      startLives += 1;
      cd2 = 12;
    }
    if (down2 && cd2 == 0 && startLives > 1) {
      startLives -= 1;
      cd2 = 12;
    }
    if (cd1 > 0) {
      cd1 -= 1;
    }
    if (cd2 > 0) {
      cd2 -= 1;
    }
    lives = startLives;
  }
  void render(){   //DRAW!
    fill(50);
    for (int i = 0; i < width; i += 100) {
      rect(i+5,height-5,90,-40);
    }
    rect(5,height-55,40,-40);
    rect(width-5,height-55,-40,-40);
    for (int i = 50; i < width-50; i += 100) {
      rect(i+5,height-55,90,-40);
    }
    fill(150);
    textSize(25);
    textAlign(LEFT);
    text("LIVES: ",10,25);
    text(lives,80,25);
    text("SCORE: ",10,height-15);
    text(score,110,height-15);
    fill(150);
    if (state == 0) {
      textSize(20);
      text("SPACE to start",10,height-100);
      textAlign(CENTER);
      text(gravity,midX-20,height-70);
      text("GRAVITY",midX-100,height-70);
      text(startLives,midX+25,height-70);
      text("LIVES",midX+100,height-70);
      textSize(15);
      text("W",midX-20,height-90);
      text("S",midX-20,height-50);
      text("UP",midX+25,height-90);
      text("DN",midX+25,height-50);
    }
    if (state == 1 && combo > 0) {
      text(combo,20,height-67.5);
    }
    if (state == 2) {
      textSize(50);
      textAlign(CENTER);
      text("LOSER!",midX,midY);
    }
  }
}
