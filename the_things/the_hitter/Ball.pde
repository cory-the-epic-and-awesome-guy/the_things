class Ball {
  float x;
  float y;
  float radius;
  float vx;
  float vy;
  color col;

  Ball() {
    radius = random(20, 50);
    x = random(radius, width - radius);
    y = random(radius, height - radius);
    vx = random(-3, 3);
    vy = random(-3, 3);
    col = color(
      random(0, 255),
      random(0, 255),
      random(0, 255));
  }
  
  Ball(float xStart, float yStart, float vxStart, float vyStart, float radiusStart) {
    radius = radiusStart;
    x = xStart;
    y = yStart;
    vx = vxStart;
    vy = vyStart;
    col = color(
      random(0, 255),
      random(0, 255),
      random(0, 255));
  }
  
  
  void move() {
    x += vx;
    y += vy;
  }

  void checkEdges() {
    if (x - radius < 0 || x + radius > width) {
      vx *= -1;
    }
    if (y - radius < 0 || y + radius > height) {
      vy *= -1;
    }
  }

  void checkCollision(Ball other) {
    if (dist(x,y,other.x,other.y) < radius + other.radius) {
      float hitAngle;
      hitAngle = atan2(other.y - y, other.x - x);
      doCollision(hitAngle, other);
    }
  }
  
  void doCollision(float hitAngle, Ball other) {
    if (other.x - x < 0) {
      hitAngle = hitAngle + PI;
    }
    if (dist(x,y,other.x,other.y) < radius + other.radius) {
      x += cos(hitAngle) * vx;
      y += sin(hitAngle) * vy;
      doCollision(hitAngle, other);
    } else {
      vx = cos(hitAngle + PI) * vx;
      vy = sin(hitAngle + PI) * vy;
      other.vx = cos(hitAngle) * vx;
      other.vy = sin(hitAngle) * vy;
      return;
    }
  }

  void render() {
    fill(col);
    ellipse(x, y, radius * 2, radius * 2);
    
  }
}
