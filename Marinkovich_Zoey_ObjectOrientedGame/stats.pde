//move stats
int basicA=15;
int strongA=25;
int heal=40;
int rest=50;

int basicE=10;
int strongE=20;
int healE=10;

//character stats
int snailHP=2;
float snailA=0.5;

int beeHP=1;
float beeA=1;

float mantisHP=0.5;
float mantisA=2;

//spider moves & stats
float spiderA=1.5;
int r=0;


// basic attack spider

void enemyBA(){
  playerHP=playerHP-(basicA*spiderA);
  spiderE=spiderE-basicE;
  turn=true;
}

// strong attack spider
void enemySA(){
  playerHP=playerHP-(strongA*spiderA);
  spiderE=spiderE-strongE;
  turn=true;
}


// rest spider
void enemyR(){
  spiderE=spiderE+rest;
  turn=true;
}
