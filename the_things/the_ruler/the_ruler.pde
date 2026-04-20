ArrayList<Integer> cellState;
int midX, midY;
int generation;
int rule;

void setup(){
  size(256,512);
  background(0);
  cellState = new ArrayList<>(width);
  generation = 0;
  rule = 128;
}

void compute(ArrayList<Integer> s, int r){
  for (int i = 0; i < s.size(); i++) {
    if (r % 128 == 0) {
      background(20);
    }
  }
}

void keyPressed(){
  compute(cellState, rule);
}
