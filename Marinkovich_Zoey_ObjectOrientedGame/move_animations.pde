//healing animation

void healingfunc(){
    for (int i=0; i<heals.length; i++){
      heals[i].displayh1();
      heals[i].fallh1();
      heals[i].again();
    }
  }

class Healing{
  PVector location;
  PVector velocity;
  PVector acceleration;
  float topspeed;
  
 
  Healing(){
    location = new PVector (random(0,100),random(250,300));
   velocity = new PVector(0,-7);
   acceleration = new PVector(random(-0.1,0.1),0.8);
   topspeed=10;
  
  }
  
  void again(){
    if(location.y>=700){
      location.x=random(0,100);
      location.y=random(250,300);
      velocity.x=0;
      velocity.y=-7;
      acceleration.x=random(-0.1,0.1);
      acceleration.y=0.8;
  }
  }
  
  void displayh1(){
    
      image(h1,location.x,location.y);
      
    
  }
  void fallh1(){
    velocity.add(acceleration);
    velocity.limit(topspeed);
    location.add(velocity);
  
}
}

//energy animation
void restingfunc(){
    for (int i=0; i<rests.length; i++){
      rests[i].displayr2();
      rests[i].fallr2();
      rests[i].again2();
    }
  }

class Resting{
  PVector location;
  PVector velocity;
  PVector acceleration;
  float topspeed;
  
 
  Resting(){
    location = new PVector (random(0,100),random(250,300));
   velocity = new PVector(0,-7);
   acceleration = new PVector(random(-0.1,0.1),0.8);
   topspeed=10;
  
  }
  
  void again2(){
    if(location.y>=700){
      location.x=random(0,100);
      location.y=random(250,300);
      velocity.x=0;
      velocity.y=-7;
      acceleration.x=random(-0.1,0.1);
      acceleration.y=0.8;
  }
  }
  
  void displayr2(){
    
      image(r1,location.x,location.y);
      
    
  }
  void fallr2(){
    velocity.add(acceleration);
    velocity.limit(topspeed);
    location.add(velocity);
  
}
}

//small attack animation
void basicfunc(){
  image(a1,shootX,shootY);
  shootX=shootX+10;
  shootY=shootY-12;
  if(shootX>=400){
    shootX=120;
    shootY=250;
    play3=false;
}
}

//strong attack animation
void strongfunc(){
  image(a2,shootX,shootY);
  shootX=shootX+10;
  shootY=shootY-12;
  if(shootX>=400){
    shootX=120;
    shootY=250;
    play4=false;
}
}
