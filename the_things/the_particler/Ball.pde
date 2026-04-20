//all unused

class Ball {
  float x;
  float y;
  float dx;
  float dy;
  float radius;
  color col;

  Ball(float startX, float startY) {
    x = startX;
    y = startY;
    dx = random(-3, 3);
    dy = random(-3, 3);
    radius = random(20, 40);
    col = color(random(255),
      random(255),
      random(255));
  }

  void update() {
    x += dx;
    y += dy;

    if (x > width || x < 0) {
      dx *= -1;
    }
    if (y > height || y < 0) {
      dy *= -1;
    }
  }
  
  void render(){
    noStroke();
    fill(col);
    ellipse(x, y, radius * 2, radius * 2);
  }
}
