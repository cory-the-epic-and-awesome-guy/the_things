Ball b1;
Ball b2;

void setup(){
  size(800,800);
  b1 = new Ball();
  b2 = new Ball();
}

void draw(){
  background(0);
  b1.move();
  b1.checkEdges();
  b1.render();
  b1.checkCollision(b2);
  b2.move();
  b2.checkEdges();
  b2.render();
}

//i am so fucking pissed off, ii had it working and this DUMBASS computer decides to TURN OFF, FREEZE COMPLETELY, AND EVERYTHING WAS LOST.
// i want to KILL.
