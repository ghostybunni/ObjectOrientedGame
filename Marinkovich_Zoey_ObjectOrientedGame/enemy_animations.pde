//energy animation
void restingfunce(){
    for (int i=0; i<restes.length; i++){
      restes[i].displayr3();
      restes[i].fallr3();
      restes[i].again3();
    }
  }

class Restinge{
  PVector location;
  PVector velocity;
  PVector acceleration;
  float topspeed;
  
 
  Restinge(){
    location = new PVector (random(300,350),random(0,100));
   velocity = new PVector(0,7);
   acceleration = new PVector(random(-0.1,0.1),-0.8);
   topspeed=10;
  
  }
  
  void again3(){
    if(location.y>=700){
      location.x=random(0,100);
      location.y=random(250,300);
      velocity.x=0;
      velocity.y=-7;
      acceleration.x=random(-0.1,0.1);
      acceleration.y=0.8;
  }
  }
  
  void displayr3(){
    
      image(r1,location.x,location.y);
      
    
  }
  void fallr3(){
    velocity.add(acceleration);
    velocity.limit(topspeed);
    location.add(velocity);
  
}
}


//basic attack
void basicfunce(){
  image(ea1,shootX2,shootY2);
  shootX2=shootX2-12;
  shootY2=shootY2+12;
  if(shootY<=0){
    shootX2=250;
    shootY2=120;
    play6=false;
}
}
//strong attack
void strongfunce(){
 
image(ea22,40,sink);
sink=sink+3;
if(sink>=260){
  sink=220;
play7=false;
}
}
