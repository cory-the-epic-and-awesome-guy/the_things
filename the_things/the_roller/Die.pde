class Die {
  float x;
  float y;
  float s;
  int t;
  int numroll;
  color colon;
  
  Die(float xPos, float yPos, int size, int timer) {
    x = xPos;
    y = yPos;
    s = size;
    t = timer;
    colon = 200;
  }
  void roll() {
    numroll = (int) random(1,7);
    if (t > 0) {
      t -= 1;
      render();
    }
  }
  void render() {
    float sx;
    float sy;
    sx = s*(-0.5*sin((2*t*PI)/30)+1);
    sy = s*(0.5*cos(((t*PI)/30)+(PI/2))+1);
    rect(x-(sx/2), y-(sy/2), sx, sy);
  }
  
}
