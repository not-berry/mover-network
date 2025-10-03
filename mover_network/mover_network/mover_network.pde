ArrayList<Mover> movers;
int nom = 20;

void setup() {
  size(800,800);
  
  movers = new ArrayList();
  

}

void draw() {
  background(0);
  
  for(int i = 0; i < movers.size(); i++) {
    Mover m = movers.get(i);
    m.show();
    m.act();
    if(!m.alive) movers.remove(i);
  }
}

void mousePressed() {
  if(mouseButton == LEFT) movers.add(new Mover());
}
