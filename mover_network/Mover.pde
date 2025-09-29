class Mover {
  PVector loc, vel;
  float d;
  
  Mover() {
    d = 10;
    loc = new PVector (random(width), random(height));
    vel = new PVector (random(-5,5), random(-5,5));
  }
  
  void show() {
    fill(255);
    stroke(255);
    strokeWeight(3);
    for(int i = 0; i < nom; i++) {
      stroke(255, 0);
      if (dist(loc.x,loc.y, movers[i].loc.x,movers[i].loc.y) < 200) stroke(255, map(dist(loc.x,loc.y, movers[i].loc.x,movers[i].loc.y), 0,200, 255,0));
      line(loc.x,loc.y, movers[i].loc.x,movers[i].loc.y);
    }
    stroke(255);
    circle(loc.x,loc.y, d);
  }
  
  void act() {
    loc.add(vel);
    
    if(loc.x < 0 || loc.x > width) vel.x = -vel.x;
    if(loc.y < 0 || loc.y > height) vel.y = -vel.y;
  }
  
}
