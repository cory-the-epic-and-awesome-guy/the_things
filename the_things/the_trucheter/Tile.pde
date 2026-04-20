class Tile {
  //fields
  float x;
  float y; 
  float tileSize;
  int type;
  
  //constructor
  Tile(float x0, float y0, float size, int t) {
    x = x0;
    y = y0;
    tileSize = size;
    type = t;
  }
  
  //methods
  void render() {
    stroke(255);
    strokeWeight(3);
    noFill();
    switch (type) {
      case 0:
        line(x, y + tileSize, x + tileSize, y);
        break;
      case 1:
        line(x, y, x + tileSize, y + tileSize);
        break;
      case 2:
        line(x, y, x, y + tileSize);
        line(x + tileSize, y, x + tileSize, y + tileSize);
        break;
      case 3:
        line(x, y, x + tileSize, y);
        line(x, y + tileSize, x + tileSize, y + tileSize);
        break;
      case 4:
        break;
    }
  }
}
