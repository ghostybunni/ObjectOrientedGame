
void mouseClicked(){
  timer=0;
  //selecting characters
if (mouseX<130 & mouseX>20 & mouseY>90 & mouseY<350 & start==true){
    start=false;
    battle=true;
    snail=true;
}

if (mouseX<260 & mouseX>130 & mouseY>90 & mouseY<350 & start==true){
    start=false;
    battle=true;
    bee=true;
}

if (mouseX<380 & mouseX>260 & mouseY>90 & mouseY<350 & start==true){
    start=false;
    battle=true;
    mantis=true;
}

//playtesting back button
//if (mouseX<50 & mouseY<50 & battle==true){
  //start=true;
    //battle=false;
    //snail=false;
   // bee=false;
   // mantis=false;
   // playerHP=200;
  //  playerE=200;
 //   spiderHP=200;
 //   spiderE=200;
 //   turn=true;
  //  r=0;
//}



// basic attack snail
if(mouseX>176 & mouseX<288 & mouseY>310 & mouseY<350 & battle==true & snail==true & playerE>=10){
  play3=true;
  spiderHP=spiderHP-(basicA*snailA);
  playerE=playerE-basicE;
  turn=false;
}
// strong attack snail
if(mouseX>176 & mouseX<288 & mouseY>350 & mouseY<390 & battle==true & snail==true & playerE>=20){
  play4=true;
  spiderHP=spiderHP-(strongA*snailA);
  playerE=playerE-strongE;
  turn=false;
}

// basic attack bee
if(mouseX>176 & mouseX<288 & mouseY>310 & mouseY<350 & battle==true & bee==true & playerE>=10){
  play3=true;
  spiderHP=spiderHP-(basicA*beeA);
  playerE=playerE-basicE;
  turn=false;
}
// strong attack bee
if(mouseX>176 & mouseX<288 & mouseY>350 & mouseY<390 & battle==true & bee==true & playerE>=20){
  play4=true;
  spiderHP=spiderHP-(strongA*beeA);
  playerE=playerE-strongE;
  turn=false;
}

// basic attack mantis
if(mouseX>176 & mouseX<288 & mouseY>310 & mouseY<350 & battle==true & mantis==true & playerE>=10){
  play3=true;
  spiderHP=spiderHP-(basicA*mantisA);
  playerE=playerE-basicE;
  turn=false;
}
// strong attack mantis
if(mouseX>176 & mouseX<288 & mouseY>350 & mouseY<390 & battle==true & mantis==true & playerE>=20){
  play4=true;
  spiderHP=spiderHP-(strongA*mantisA);
  playerE=playerE-strongE;
  turn=false;
}




  // heal  player
if(mouseX>288 & mouseX<400 & mouseY>310 & mouseY<350 & battle==true & playerE>=10){
  playerHP=playerHP+heal;
  playerE=playerE-healE;
  turn=false;
  play=true;
}







// rest player
if(mouseX>288 & mouseX<400 & mouseY>350 & mouseY<390){
  playerE=playerE+rest;
  turn=false;
  play2=true;
}
  


    
  }
