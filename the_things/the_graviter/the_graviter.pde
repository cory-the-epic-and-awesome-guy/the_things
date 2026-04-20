float x;
float y;
int radius;
float vx;
float vy;
float ax;
float ay;
float angle;
float powah;

void setup(){
  size(600,600);
  radius = 20;
  x = width / 2; 
  y = height / 2;
  vx = 0;
  vy = 0;
  ax = 0;
  ay = 0;
}

void angulate(){
  angle = atan2(mouseY - y, mouseX - x);
  ax = cos(angle) * powah;
  ay = sin(angle) * powah;
}

void draw(){
  background(0);
  angulate();
  vx += ax;
  vy += ay;
  x += vx;
  y += vy;
  
  if (mousePressed){
    powah = 10;  //+ (1 / dist(mouseX, mouseY, x, y) + 1 );
  } else {      // these made the mouse pull harder when the ball was closer3+
    powah = 1; //+ (1 / dist(mouseX, mouseY, x, y) + 1 );
  }
  if (x >= width - radius || x <= 0 + radius){
    ax *= -0.5;
    vx *= -0.8;  
  }
  if (y > height - radius || y < 0 + radius){
    ay *= -0.5;
    vy *= -0.8;
  }
  
  x = constrain(x, radius, width - radius);
  y = constrain(y, radius, height - radius);
  
  ellipse(x, y, radius * 2, radius * 2);
}
