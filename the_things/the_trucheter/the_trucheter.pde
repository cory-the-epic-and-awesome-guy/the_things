ArrayList<Tile> tiles;
float tileSize;
void setup(){
  size(720, 480);
  tiles = new ArrayList<>();
  tileSize = 20;
  //noLoop();
}

void draw(){
  background(0);
  while (tiles.size() > 0) {
    tiles.remove(0);
  }
  for (int j = 0; j < height; j += tileSize) {
    for (int i = 0; i < width; i += tileSize) {
      if (mouseX == constrain(mouseX,i,i+tileSize) || mouseY == constrain(mouseY,j,j+tileSize)) {
        tiles.add(new Tile(i,j,tileSize,(int) random(4)));
      } else {
        tiles.add(new Tile(i,j,tileSize,4));
      }
    }
  }
  for (int i = 0; i < tiles.size(); i += 1) {
    tiles.get(i).render();
  }
}

void mousePressed(){
  while (tiles.size() > 0) {
    tiles.remove(0);
  }
  redraw();  
}
