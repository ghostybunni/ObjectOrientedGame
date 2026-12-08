//select sprites
PImage s;
PImage b;
PImage m;
PImage sS;
PImage bS;
PImage mS;
//back sprites
PImage snailS;
PImage beeS;
PImage mantisS;
//spider
PImage spider;
//options
PImage p1;
PImage p2;
PImage p3;
PImage p4;
PImage p1h;
PImage p2h;
PImage p3h;
PImage p4h;
//bars
PImage barh;
PImage bare;
//move particles
PImage h1;
PImage r1;
PImage a1;
PImage a2;
PImage ea1;
PImage ea21;
PImage ea22;
PImage r2;

//for timing animations
int timer=0;
boolean play=false;
boolean play2=false;
boolean play3=false;
boolean play4=false;

boolean play5=false;
boolean play6=false;
boolean play7=false;

float shootX=120;
float shootY=250;
float shootX2=250;
float shootY2=120;
float sink=220;
//states
boolean snail=false;
boolean bee=false;
boolean mantis=false;
boolean start=true;
boolean battle=false;
boolean turn=true;
boolean win=false;
boolean lose=false;



PVector location;
PVector velocity;
PVector acceleration;

//move animation arrays
Healing[] heals = new Healing[3];
Resting[] rests = new Resting[3];
Restinge[] restes = new Restinge[3];



void setup(){
  size(400,400);
  frameRate(60);
  imageMode(CORNER);
  s=loadImage("snail_little.png");
  b=loadImage("bee_little.png");
  m=loadImage("mantis_little.png");
  sS=loadImage("snail_stats.png");
  bS=loadImage("bee_stats.png");
  mS=loadImage("mantis_stats.png");
  snailS=loadImage("snail.png");
  beeS=loadImage("bee.png");
  mantisS=loadImage("mantis.png");
  p1=loadImage("pick1.png");
  p2=loadImage("pick2.png");
  p3=loadImage("pick3.png");
  p4=loadImage("pick4.png");
  p1h=loadImage("pick1hover.png");
  p2h=loadImage("pick2hover.png");
  p3h=loadImage("pick3hover.png");
  p4h=loadImage("pick4hover.png");
  barh=loadImage("barh.png");
  bare=loadImage("bare.png");
  spider=loadImage("spider.png");
  h1=loadImage("heal1.png");
  r1=loadImage("rest1.png");
  a1=loadImage("attack1.png");
  a2=loadImage("attack2.png");
  ea1=loadImage("enemy1.png");
  ea21=loadImage("enemy21.png");
  ea22=loadImage("enemy22.png");
  r2=loadImage("rest2.png");
  
  //move animation arrays
  for(int i=0; i<heals.length; i++){
    heals[i]= new Healing();
  }
    
    for(int i=0; i<rests.length; i++){
    rests[i]= new Resting();
  }
  
  for(int i=0; i<restes.length; i++){
    restes[i]= new Restinge();
  }
  
  
  
}

void draw(){
  if(start==true){
  startup();
  }
  if(battle==true){
  fight();
  }
  timer = timer+1;
  if (timer >= 60){
    timer=0;
    play=false;
    play2=false;
    play5=false;
  }
  if (play==true){
    healingfunc();
}
if (play2==true){
  restingfunc();
}
if (play3==true){
  basicfunc();
}
if (play4==true){
  strongfunc();
}

if (play5==true){
  restingfunce();
}
if (play6==true){
  basicfunce();
}
if (play7==true){
  strongfunce();
}
if (win==true){
  wincon();
}
if (lose==true){
  losecon();
}
}

//starting screen
void startup(){
  background(255);
  noStroke();
  fill(30,60,40);
  textSize(48);
  text("Choose Your Bug",30,30,340,60);
  

  
  //hovering shows which is selected
  fill(200);
  if (mouseX<130 & mouseX>20 & mouseY>90 & mouseY<350){
    rect(20,90,120,240);
  } else if (mouseX<260 & mouseX>130 & mouseY>90 & mouseY<350){
    rect(140,90,120,240);
  } else if (mouseX<380 & mouseX>260 & mouseY>90 & mouseY<350){
    rect(260,90,120,240);
  }
  
    //bug sprites
  image(s,30,100);
  image(b,150,100);
  image(m,270,100);
  
//stats
  image(sS,28,230);
  image(bS,148,230);
  image(mS,268,230);
  

}
