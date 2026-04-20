int[][] cells;

int midX, midY;
int size;
boolean torus;
boolean on;

void setup(){
  //size(600,100);
  fullScreen();
  midX = width/2;
  midY = height/2;
  size = 5;
  torus = true;
  on = false;
  background(0);
  noStroke();
  
  cells = new int[height/size][width/size];
  setCells();
}

void draw(){
  background(0);
  drawCells(cells, size);
  if (on) {
    doCells();
  }
}

void mousePressed(){
  
  toggleCell(cells, mouseY/size, mouseX/size);
}

void keyPressed(){
  if (keyCode == ENTER) {
    if (on) {
      on = false;
    } else {
      on = true;
    }
  }  else if (keyCode == ' ') {
    doCells();
  } else if (keyCode == SHIFT) {
    cells[wrap(mouseY/size, cells.length-1)][wrap(mouseX/size, cells[0].length-1)] = 1;
  } else if (keyCode == CONTROL) {
    cells[wrap(mouseY/size, cells.length)][wrap(mouseX/size, cells[0].length)] = 0;
  } else if (key == 'r') {
    setCells();
  } else if (key == 'n') {
    cells = new int[height/size][width/size];
  }
}

int mrRoger(int [][] board, int y, int x){
  int count = 0;
  
  int startY = y-1;
  int endY = y+1;
  int startX = x-1;
  int endX = x+1;
  
  if (!torus) {
    if (y == 0) {
      startY = y;
    }
    if (y == board.length-1) {
      endY = y;
    }
    if (x == 0) {
      startX = x;
    }
    if (x == board[0].length-1) {
      endX = x;
    }
  }
  
  for (int i = startY; i <= endY; i++) {
    for (int j = startX; j <= endX; j++) {
      if (board[wrap(i,board.length-1)][wrap(j,board[0].length-1)] == 1) count++;
    }
  }
  
  if (board[y][x] == 1) count--;
  
  return count;
}

int wrap(int input, int bound){
  int work = input;
  while (work > bound) {
    work -= bound;
  }
  while (work < 0) {
    work += bound;
  }
  return work;
}

void doCells(){
  int[][] work = new int[cells.length][cells[0].length];
  for (int y = 0; y < cells.length; y++) {
    for (int x = 0; x < cells[y].length; x++) {
      int r = mrRoger(cells, y, x);
      if ((r == 4 || r == 5 || r == 6 || r == 7 || r == 8) && cells[y][x] == 0 ) {
        work[y][x] = 1;             //begin
      } else if (r == 2 || r == 3 || r == 4 || r == 5) {
        work[y][x] = cells[y][x]; // stay
      } else {
        work[y][x] = 0;         // die
      }
    }
  }
  cells = work;
}

void setCells(){
  for (int i = 0; i < cells.length; i++) {
    for (int j = 0; j < cells[0].length; j++) {
      cells[i][j] = (int)random(2);
    }
  }
}

void drawCells(int[][] board, int s){
  for (int y = 0; y < board.length; y++) {
    for (int x = 0; x < board[y].length; x++) {
      if (cells[y][x] == 1) rect(x*s,y*s,s,s);
    }
  }
}

void toggleCell(int[][] board ,int y, int x){
  if (board[y][x] == 1) {
    board[y][x] = 0;
  } else {
    board[y][x] = 1;
  }
}
