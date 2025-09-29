Mover[] movers;
int nom = 20;

void setup() {
  size(800,800);
  
  movers = new Mover[nom];
  
  for(int i = 0; i < nom; i++) {
    movers[i] = new Mover();
  }
}

void draw() {
  background(0);
  
  for(int i = 0; i < nom; i++) {
    movers[i].show();
    movers[i].act();
  }
}
