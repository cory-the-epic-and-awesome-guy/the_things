class Brick {
  float x, y;
  int w, h;
  int hp, maxHealth;
  color c;
  
  Brick(float xPos, float yPos, int wide, int high, int health){
    x = xPos;
    y = yPos;
    w = wide;
    h = high;
    hp = health;
    maxHealth = health;
    c = color(255);
  }
  void render(){
    fill(255);
    rect(x-(w/2),y-(h/2),w,h);   //DRAW!
    fill(0);
    textSize(min(h/2,w));
    textAlign(CENTER);
    text(hp,x,y);
  }
}
