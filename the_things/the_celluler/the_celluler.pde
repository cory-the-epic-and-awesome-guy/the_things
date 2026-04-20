int midX, midY;
int rule;
int gen;
int edge, start;
int[] cells;// = {0,0,0,0,0,0,1,0,0,0,0,0,0};

void setup(){
  size(1025,511);
  //fullScreen();
  midX = width/2;
  midY = height/2;
  // SETTINGS! //
    rule = 150; //set the rule here
    start = 2;  //set how the cells should start: 0 = single, 1 = even, 2 = random
    edge = 0;   //set if edge cells be treated as dead or alive
  //        //
  setCells(start);
  gen = 0;
  background(0);
  noStroke();
  noLoop();
}

void draw(){
  background(0);
  while (gen < height) {
    gen += 1;
    int[] work = new int[cells.length];
    for (int i = 0; i < cells.length; i++) {
      work[i] = doCell(cells,i,rule);
    }
    cells = work;
    /*
    for (int i = 0; i < cells.length; i++) {
      print(cells[i]);
    }
    println();
    */
    drow(cells);
  }
};

void keyPressed(){
  gen = 0;
  start = (start + 1) % 3;
  println("start " + start);
  setCells(start);
  redraw();
}

void mousePressed(){
  rule = (rule + 1) % 256;
  println("rule " + rule);
  gen = 0;
  setCells(start);
  redraw();
}

int doCell(int[] c, int i, int r){
  int left,center,right;
  if (i > 0) {
    left = c[i-1];
  } else {
    left = edge;
  }
  center = c[i];
  if (i < c.length-1) {
    right = c[i+1];
  } else {
    right = edge;
  }
  
  int state = (left*4)+(center*2)+right;
  //println("left="+left);
  //println("center="+center);
  //println("right="+right);
  //println("state="+state);
  
  switch (state) {
    case 0: return pullDigit(r,0,2);
    case 1: return pullDigit(r,1,2);
    case 2: return pullDigit(r,2,2);
    case 3: return pullDigit(r,3,2);
    case 4: return pullDigit(r,4,2);
    case 5: return pullDigit(r,5,2);
    case 6: return pullDigit(r,6,2);
    case 7: return pullDigit(r,7,2);
    default: return 0;
  }
}

int pullDigit(int input, int digit, int base){
  return (input/(int)pow(base,digit))%base;
}

void setCells(int mode){
  if (mode == 0) {
    cells = new int[width];
    cells[midX] = 1;
  } else if (mode == 1) {
    cells = new int[width];
    for (int i = 0; i < cells.length; i += 2) {
      cells[i] = 1;
    }
  } else if (mode == 2) {
    cells = new int[width];
    for (int i = 0; i < cells.length; i ++) {
      cells[i] = (int)random(2);
    }
  }
}

void drow(int[] c){
  for (int i = 0; i < c.length; i++) {
    if (c[i] == 1) {
      rect(i,gen,1,1);
    }
  }
}
