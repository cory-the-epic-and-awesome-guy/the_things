ArrayList<Particle> boomboom;
boolean isSpace, isMouse;
int timer = 0;

void setup(){
  size(1200,600);
  background(0);
  boomboom = new ArrayList<>();
}

void draw(){
  background(0);
  while (boomboom.size() > 1000) { //increase this number to change the maximum amount of projectiles
    boomboom.remove(1);
  }
  for (int i = 0; i < boomboom.size(); i += 1) {
    boomboom.get(i).move(isSpace);
    boomboom.get(i).render();
  }
  if (mousePressed && timer == 0) {
    timer = 3; //lower numbers make particles spawn faster
    for (int i = 0; i < 10; i++) {
    boomboom.add(new Particle(mouseX,mouseY));
    }
  }
  if (timer > 0) {
    timer -= 1;
  }
}

//key code below//

void keyPressed(){
  setKey(keyCode,true);
}

void keyReleased(){
  setKey(keyCode,false);
}

void setKey(int k, boolean b){
  if (k == ' ') {
    isSpace = b;
  }
}
