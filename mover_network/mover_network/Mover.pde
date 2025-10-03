class Mover {
  PVector loc, vel;
  float d;
  boolean alive;
  
  Mover() {
    d = 10;
    loc = new PVector (mouseX, mouseY);
    vel = new PVector (random(-3,3), random(-3,3));
    alive = true;
  }
  
  void show() {
    fill(255);
    stroke(255);
    strokeWeight(3);
    for(int i = 0; i < movers.size(); i++) {
      Mover other = movers.get(i);
      stroke(255, 0);
      if (dist(loc.x,loc.y, other.loc.x,other.loc.y) < 200) stroke(255, map(dist(loc.x,loc.y, other.loc.x,other.loc.y), 0,200, 255,0));
      line(loc.x,loc.y, other.loc.x,other.loc.y);
    }
    stroke(255);
    circle(loc.x,loc.y, d);
  }
  
  void act() {
    loc.add(vel);
    
    if(loc.x < d/2 || loc.x > width - d/2) vel.x = -vel.x;
    if(loc.y < d/2 || loc.y > height - d/2) vel.y = -vel.y;
    
    if(dist(loc.x, loc.y, mouseX, mouseY) < d/2 && mousePressed && mouseButton == RIGHT) alive = false;
  }
  
}
