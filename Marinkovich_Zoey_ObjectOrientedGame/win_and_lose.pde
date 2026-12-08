//if won your character shows on screen and automatically resets game
void wincon(){
  background(200,255,200);
  if(snail==true){
    image(snailS,120,120);
  }
  if(bee==true){
    image(beeS,120,120);
  }
  if(mantis==true){
    image(mantisS,120,120);
  }
  if (frameCount>=300){
   start=true;
    battle=false;
    snail=false;
    bee=false;
    mantis=false;
    playerHP=200;
    playerE=200;
    spiderHP=200;
    spiderE=200;
    turn=true;
    r=0;
    lose=false;
    win=false;
  }
}

//if lost spider shows on screen and automatically resets
void losecon(){
    
      background(255,200,200);
      image(spider,100,100);
      if (frameCount>=300){
   start=true;
    battle=false;
    snail=false;
    bee=false;
    mantis=false;
    playerHP=200;
    playerE=200;
    spiderHP=200;
    spiderE=200;
    turn=true;
    r=0;
    lose=false;
    win=false;
  }
}
