float playerHP=200;
float playerE=200;
float spiderHP=200;
float spiderE=200;

void fight(){
  
  background(255);
  
  //which playable is selected
  if (snail==true){
  image(snailS,0,240);
  }
  if (bee==true){
  image(beeS,0,240);
  }
  if (mantis==true){
  image(mantisS,0,240);
  }
  
  //your info
  noStroke();
  
  image(barh,176,262);
  image(bare,176,286);
  
  //player health
  fill(30,180,80);
  rect(196,266,playerHP,16);
  
  //player energy
  fill(0,180,240);
  rect(196,290,playerE,16);
  
  image(p1,176,310);
  image(p2,288,310);
  image(p3,176,350);
  image(p4,288,350);
  
  //hovering highlings options
  if(mouseX>176 & mouseX<288 & mouseY>310 & mouseY<350){
    image(p1h,176,310);
  } else if(mouseX>288 & mouseX<400 & mouseY>310 & mouseY<350){
    image(p2h,288,310);
  } else if(mouseX>176 & mouseX<288 & mouseY>350 & mouseY<390){
    image(p3h,176,350);
  } else if(mouseX>288 & mouseX<400 & mouseY>350 & mouseY<390){
    image(p4h,288,350);
  }
  
  
    //spider
    fill(170);
    image(spider,200,0);
    //spider bars
    image(barh,0,10);
    image(bare,0,34);
    //spider health
    fill(30,180,80);
  rect(20,14,spiderHP,16);
    //spider energy
    fill(0,180,240);
  rect(20,38,spiderE,16);
  
  //mins and maxes
  if(playerHP >=201){
    playerHP=200;
  }
   if(playerE >=201){
    playerE=200;
  }
  if(playerHP <=0){
    frameCount=0;
    lose=true;
    playerHP=200;
    
  }
  if(playerE <=0){
    playerE=0;
  }
  if(spiderHP <=0){
    frameCount=0;
    win=true;
    spiderHP=200;
    
  }
  if(spiderE <=0){
    spiderE=0;
  }
  if(spiderE >=201){
    spiderE=200;
  }

    
    //spider turns
    if(turn==false & timer>=55){
      r=int(random(1,4));
      
      //spider basic and strong attacks. damage is dependent on character's health
      if(r==1 & snail==true){
      playerHP=playerHP-(basicA*spiderA/snailHP);
      play6=true;
     spiderE=spiderE-basicE;
      } else if(r==2 & snail==true) {
        play7=true;
        playerHP=playerHP-(strongA*spiderA/snailHP);
  spiderE=spiderE-strongE;
      }else if(r==1 & bee==true){
      playerHP=playerHP-(basicA*spiderA/beeHP);
      play6=true;
     spiderE=spiderE-basicE;
      } else if(r==2 & bee==true) {
        play7=true;
        playerHP=playerHP-(strongA*spiderA/beeHP);
  spiderE=spiderE-strongE;
  }else if(r==1 & mantis==true){
    play6=true;
      playerHP=playerHP-(basicA*spiderA/mantisHP);
      
     spiderE=spiderE-basicE;
      } else if(r==2 &mantis==true) {
        play7=true;
        playerHP=playerHP-(strongA*spiderA/mantisHP);
  spiderE=spiderE-strongE;
  
  
  //spider rest
      } else if(r==3 & spiderE<200) {
        play5=true;
        spiderE=spiderE+30;
      }
      
      //spider rest if no energy
      if(r==1 & spiderE==0){
        play5=true;
        spiderE=spiderE+30;
      }
       if(r==2 & spiderE==0){
        play5=true;
        spiderE=spiderE+30;
      }
      
        
        r=0;
      turn=true;
    }
    

    
  }
