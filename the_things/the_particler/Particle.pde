class Particle {
  float x, y;
  float dx, dy;
  color col;
  float angle;
  float speed;
  float mass;
  
  Particle(float startX, float startY){
    x = startX;
    y = startY;
    col = color(random(128,255),random(128),0);
    angle = random(TAU);
    mass = random(0.1,0.5);
    speed = random(5)-mass;
    dx = cos(angle)*speed;
    dy = sin(angle)*speed;
  }
  
  void move(boolean go){
    angle = atan2(mouseY-y,mouseX-x);
    if (go) {
      dx += cos(angle)*(mass*2);
      dy += sin(angle)*(mass*2);
    }
    dy += 0.2*mass*5;
    x += dx;
    y += dy;
    if (x != constrain(x,0,width) || y != constrain(y,0,height)) {
      dx = 0;
      dy = 0;
    }
    x = constrain(x,0,width);
    y = constrain(y,0,height);
  }
  
  void render(){
    strokeWeight(mass*10);
    stroke(col);
    point(x,y);
  }
  
}
