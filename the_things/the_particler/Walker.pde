//all unused

class Walker {
  float x;
  float y;
  float dx;
  float dy;
  color col;
                    
  Walker(float startX, float startY){
    x = startX;
    y = startY;
    dx = 0;
    dy = 0;
    col = color(random(128,255),random(128),0);
  }
  
  void update(){
    dx = random(-1,1);
    dy = random(-1, 1);
    x += dx;
    y += dy;
    x = constrain(x,0,width);
    y = constrain(y,0,height);
  }
  
  void render(){
    strokeWeight(2);
    stroke(col);
    point(x, y);
  }
  
}
