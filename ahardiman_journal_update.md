# Berta's Creative Coding Journal

## Midterm Progress (Week 10) Tuesday, April 2nd, 2019

I've been able to create 9 moving objects total with the class function. At first, I thought that I didn't need to use class for the objects but then it got too cluttered and I wasn't able to separate the motions I want for each object. 

I started using class to separate each objects and to better organize my code but then I ended up with 10 tabs and again, it gets disorganized. I didn't know how to solve this so I booked an appointment with the amazing TA. 
 
I saw the TA last night and asked a few critical questions for my existing code: How to create parameter for moving objects so that it stays in a certain block?
How to rotate continuously? I tried to rotate shapes but it ended up just rotating the shape but not creating that continuous motion. 

The TA told me that I could combine all my object classes in one tab and that I could combine the parameters under the array function with the push and pop matrix. 

He also explained to me the translate function, which is essentially setting a new location for that object. If (0,0) is usually on the top left corner, this moves it down to whereever you set it to be.

He also introduced me to the sin function, which got me a little intimidated so he suggested that I play around using the sin function. 

To continuously rotate a shape, he said I was right by using the rotate function but I didn't add frameCount–which makes it move continuously. 

After taking all his feedback and reiterating my code, I ended up with 2 tabs. Yay! ˙˚ʚ(´◡`)ɞ˚˙

## Midterm Progress (Week 9) Sunday, March 31st, 2019

I'm a bit torn between what to use for my poster. Since I'm going to have 9 objects in it, I'm thinking of using class to better organize my code. Right now it looks a bit cluttered ಠ_ಠ 

I determined the motions that I want in each object but I think I need to consult the TA on how to keep each objects contained in each parameter. 
<br>

‿︵‿︵(ಥ﹏ಥ)‿︵‿︵
<br>

Below is my code for the main code, there are other 9 tabs open for the object classes. 

```
Square s;
ShrinkingCircle sc;
Line l;
Triangle t;
MovingCircle mc;
RotatingPoints rp;
MovingLine ml;
BlinkingCircle bc;

void setup() {
  size(600,800,P3D);
  s = new Square();
  sc = new ShrinkingCircle();
  l = new Line();
  t = new Triangle();
  mc = new MovingCircle();
  rp = new RotatingPoints();
  ml = new MovingLine();
  bc = new BlinkingCircle();
}

void draw() {
 background(255);
 
 //jitter square
     s.jitter();
     s.display();
 
 //shrinking circle
     sc.shrinks();
     sc.display();
     
 //rotating line
     l.rotating(); // how??
     l.display();
     
 //b&w triangle
     t.blinks(); // how??
     t.display();
     
 //moving circle
     mc.moves(); 
     mc.display();
     
 //rotating 2 points
     rp.rotation(); //how??
     rp.display();
     
 //x-axis moving line
     ml.moving();
     ml.display();
     
 //b&w circle
     bc.blinking();
     bc.display();
 
 //rotating circular points
     
}
```

## Midterm Progress (Week 9) Monday, March 26th, 2019

I've been researching for snippets of code to make my programming poster and I encountered one that I really like ٩(๑❛ᴗ❛๑)۶ Link [here](https://www.openprocessing.org/sketch/510174). I'm organizing my poster with 9 objects in mind–with the layout similar to the code below. 

```
// Title: Motion Catalog
// Author: FAL
// Date: 3. Oct. 2017
// Made with p5.js v0.5.14 (plugin: p5.sound.js v0.3.5)

// (It's my first time coding with p5.js!!)


var soundEnabled = true;
var myOscillator;
var playingSound;
var previousSoundTimeStamp;

var myElementSet;

var frameCountPerCicle = 60;
var currentCicleFrameCount;
var
  currentCicleProgressRatio,
  currentCicleQuadEaseInRatio,
  currentCicleQuadEaseOutRatio,
  currentCicleQuartEaseInRatio,
  currentCicleQuartEaseOutRatio;

var backgroundColor;

function setup() {
  createCanvas(640, 640);
  backgroundColor = color(240);

  myOscillator = new p5.Oscillator();
  myOscillator.setType('sine');
  myOscillator.freq(880);
  myOscillator.amp(0);
  myOscillator.start();

  ellipseMode(CENTER);
  rectMode(CENTER);

  myElementSet = new ElementSet(4, 40);

  myElementSet.push(drawShrinkingCircle);
  myElementSet.push(drawExpandingRipple);
  myElementSet.push(drawPulsingQuadrangle);
  myElementSet.push(drawTransformingEllipse);

  myElementSet.push(drawFadingAwayCircle);
  myElementSet.push(drawHittingLine);
  myElementSet.push(drawBouncingCircle);
  myElementSet.push(drawJitteringCircle);

  myElementSet.push(drawRotatingCross);
  myElementSet.push(drawRotatingCircles);
  myElementSet.push(drawOrbit);
  myElementSet.push(drawPulsingSomething);

  myElementSet.push(drawPoppingCircles);
  myElementSet.push(drawExplodingSquare);
  myElementSet.push(drawSpectrum);
  myElementSet.push(drawString);
}

function draw() {
  background(backgroundColor);
  updateCurrentCicleProgress();

  myElementSet.display();

  if (soundEnabled) {
    if (frameCount % frameCountPerCicle == 0) playSound();
    if (playingSound && millis() - previousSoundTimeStamp > 20) {
      myOscillator.amp(0, 0.001);
      playingSound = false;
    }
  }
}

function updateCurrentCicleProgress() {
  currentCicleFrameCount = frameCount % frameCountPerCicle;
  currentCicleProgressRatio = currentCicleFrameCount / frameCountPerCicle;
  currentCicleQuadEaseInRatio = currentCicleProgressRatio * currentCicleProgressRatio;
  currentCicleQuadEaseOutRatio = -sq(currentCicleProgressRatio - 1) + 1;
  currentCicleQuartEaseInRatio = pow(currentCicleProgressRatio, 4);
  currentCicleQuartEaseOutRatio = -pow(currentCicleProgressRatio - 1, 4) + 1;
}

function mouseClicked() {
  if (soundEnabled) myOscillator.stop();
  else myOscillator.start();
  soundEnabled = !soundEnabled;
}

function playSound() {
  myOscillator.amp(1, 0.02);
  // myOscillator.amp(0, 0.1, 0.02);  // Did not work in OpenProcessing, therefore used millis() as an alternative
  previousSoundTimeStamp = millis();
  playingSound = true;
}



var ElementSet = function(elementXCount, elementDisplaySize) {
  var elementArray = [];
  var positionInterval = width / (elementXCount + 1);
  var xIndex = 0;
  var yIndex = 0;

  this.push = function(displayFunction) {
    elementArray.push(new Element(
      (xIndex + 1) * positionInterval,
      (yIndex + 1) * positionInterval,
      displayFunction
    ));
    xIndex++;
    if (xIndex >= elementXCount) {
      xIndex = 0;
      yIndex++;
    }
  };

  this.display = function() {
    for (var elementIndex = 0, elementNumber = elementArray.length; elementIndex < elementNumber; elementIndex++) {
      elementArray[elementIndex].display(elementDisplaySize);
    }
  };
};

var Element = function(x, y, displayFunction) {
  this.xPosition = x;
  this.yPosition = y;
  this.display = displayFunction;
};



function drawShrinkingCircle(size) {
  var diameter = size * (1.5 - currentCicleQuartEaseOutRatio);
  noStroke();
  fill(0);
  ellipse(this.xPosition, this.yPosition, diameter, diameter);
}

function drawExpandingRipple(size) {
  var diameter = size * 1.5 * currentCicleQuartEaseOutRatio;
  stroke(0);
  strokeWeight(size * 0.2 * (1 - currentCicleQuartEaseOutRatio));
  noFill();
  ellipse(this.xPosition, this.yPosition, diameter, diameter);
}

function drawHittingLine(size) {
  var offsetYPosition = -size * 0.25 + size * 0.5 * (1 - currentCicleQuartEaseOutRatio);
  noStroke();
  fill(0);
  rect(this.xPosition, this.yPosition + offsetYPosition, size * 0.1, size);
}

function drawPulsingQuadrangle(size) {
  var radius = size * 0.5;
  if (currentCicleProgressRatio < 0.1) {
    radius += radius * currentCicleProgressRatio * 10;
  } else if (currentCicleProgressRatio < 0.2) {
    radius += radius * (1 - (currentCicleProgressRatio - 0.1) * 10);
  }
  stroke(0);
  strokeWeight(1);
  noFill();
  quad(
    this.xPosition + radius, this.yPosition,
    this.xPosition, this.yPosition + radius,
    this.xPosition - radius, this.yPosition,
    this.xPosition, this.yPosition - radius
  );
}

function drawRotatingCross(size) {
  var rotationAngle = PI * currentCicleQuartEaseOutRatio;
  noStroke();
  fill(0);
  push();
  translate(this.xPosition, this.yPosition);
  rotate(rotationAngle);
  rect(0, 0, size, size * 0.15);
  rect(0, 0, size * 0.15, size);
  pop();
}

function drawRotatingCircles(size) {
  var rotationAngle = PI * currentCicleQuartEaseOutRatio;
  var diameter = size * 0.2;
  noStroke();
  fill(0);
  push();
  translate(this.xPosition, this.yPosition);
  rotate(rotationAngle);
  ellipse(0, -size * 0.5, diameter, diameter);
  ellipse(0, +size * 0.5, diameter, diameter);
  pop();
}

function drawFadingAwayCircle(size) {
  var alpha = 255 * (1 - currentCicleQuartEaseOutRatio);
  var offsetYPosition = size * 1.2 * (0.5 - currentCicleQuartEaseOutRatio);
  var diameter = size * 0.5;
  noStroke();
  fill(0, alpha);
  ellipse(this.xPosition, this.yPosition + offsetYPosition, diameter, diameter);
}

function drawBouncingCircle(size) {
  var offsetYPosition = size * 0.5 - size * 5 * currentCicleProgressRatio + size * 5 * currentCicleQuadEaseInRatio;
  var diameter = size * 0.3;
  noStroke();
  fill(0);
  ellipse(this.xPosition, this.yPosition + offsetYPosition, diameter, diameter);
}

function drawTransformingEllipse(size) {
  var xAxis = size * 0.6 * (2 - currentCicleQuartEaseOutRatio);
  var yAxis = size * 0.6 * (1 + currentCicleQuartEaseOutRatio);
  stroke(0);
  strokeWeight(1);
  noFill();
  ellipse(this.xPosition, this.yPosition, xAxis, yAxis);
}

function drawOrbit(size) {
  var angle = -HALF_PI + TWO_PI * currentCicleQuartEaseOutRatio;
  var particleSize = size * 0.2;
  var radius = size * 0.5;
  stroke(0);
  strokeWeight(1);
  noFill();
  ellipse(this.xPosition, this.yPosition, size, size);
  noStroke();
  fill(0);
  ellipse(this.xPosition + radius * cos(angle), this.yPosition + radius * sin(angle), particleSize, particleSize);
}

function drawPoppingCircles(size) {
  var diameter = size * 0.3 * (1 - currentCicleProgressRatio);
  var distance = size * 0.7 * (currentCicleQuartEaseOutRatio);
  stroke(0);
  strokeWeight(1);
  noFill();
  for (var i = 0; i < 5; i++) {
    var rotationAngle = -HALF_PI + i * TWO_PI / 5;
    push();
    translate(this.xPosition, this.yPosition);
    rotate(rotationAngle);
    ellipse(distance, 0, diameter, diameter);
    pop();
  }
}

function drawExplodingSquare(size) {
  var sideLength = size * 0.7;
  var alpha = 255 * currentCicleQuadEaseInRatio;
  var rotationAngle = TWO_PI * currentCicleQuartEaseOutRatio;
  var particleSize = size * 0.2;
  var particleBaseDistance = size * currentCicleQuadEaseOutRatio;
  var particleRotationAngle = TWO_PI * currentCicleProgressRatio;
  var particleAlpha = 255 * (1 - currentCicleQuartEaseOutRatio);

  stroke(0, alpha);
  strokeWeight(1);
  noFill();
  push();
  translate(this.xPosition, this.yPosition);
  rotate(rotationAngle);
  rect(0, 0, sideLength, sideLength);
  pop();

  stroke(0, particleAlpha);
  for (var i = 0; i < 16; i++) {
    var directionAngle = i * TWO_PI / 16;
    var distanceFactor = 1 + 0.5 * sin(i * 10);
    push();
    translate(
      this.xPosition + particleBaseDistance * distanceFactor * cos(directionAngle),
      this.yPosition + particleBaseDistance * distanceFactor * sin(directionAngle)
    );
    rotate(particleRotationAngle);
    rect(0, 0, particleSize, particleSize);
    pop();
  }
}

function drawPulsingSomething(size) {
  var angle = TWO_PI * currentCicleQuartEaseOutRatio;
  var particleSize = size * 0.2;
  var halfSize = size * 0.5;
  stroke(0);
  strokeWeight(1);
  line(this.xPosition - halfSize, this.yPosition, this.xPosition + halfSize, this.yPosition);
  noStroke();
  fill(0);
  ellipse(
    this.xPosition - halfSize + size * currentCicleProgressRatio,
    this.yPosition - halfSize * sin(angle),
    particleSize,
    particleSize
  );
}

function drawJitteringCircle(size) {
  var maxDisplacement = size * 0.5 * (1 - currentCicleQuadEaseOutRatio);
  var diameter = size * 0.3;
  noStroke();
  fill(0);
  ellipse(
    this.xPosition + random(-maxDisplacement, maxDisplacement),
    this.yPosition + random(-maxDisplacement, maxDisplacement),
    diameter,
    diameter
  );
}

function drawSpectrum(size) {
  var amplitude = size * (0.2 + 0.8 * (1 - currentCicleQuadEaseOutRatio));
  var barWidth = size * 0.1;
  var barInterval = size * 0.2;
  var halfSize = size * 0.5;
  var offsetXPosition = -halfSize + barWidth * 0.5;
  push();
  rectMode(CORNER);
  noStroke();
  fill(0);
  for (var i = 0; i < 6; i++) {
    var barLength = amplitude * random(1);
    rect(
      this.xPosition + offsetXPosition + i * barInterval,
      this.yPosition + halfSize - barLength,
      barWidth,
      barLength
    );
  }
  pop();
}

function drawString(size) {
  var diameter = size * 0.15;
  var amplitude = size * 0.5 * (1 - currentCicleProgressRatio);
  var halfLength = size * 0.7;
  var yDisplacement = amplitude;
  if (currentCicleFrameCount % 2 == 0) {
    yDisplacement = -yDisplacement;
  }

  stroke(0);
  strokeWeight(1);
  noFill();
  for (var i = 0; i < 3; i++) {
    if (i >= 1) {
      yDisplacement = amplitude * random(-1, 1);
    }
    bezier(
      this.xPosition - halfLength, this.yPosition,
      this.xPosition, this.yPosition + yDisplacement,
      this.xPosition, this.yPosition + yDisplacement,
      this.xPosition + halfLength, this.yPosition
    );
  }
  noStroke();
  fill(0);
  ellipse(this.xPosition - halfLength, this.yPosition, diameter, diameter);
  ellipse(this.xPosition + halfLength, this.yPosition, diameter, diameter);
}
```

##Midterm Progress (Week 8 Spring Break) Friday, March 22nd, 2019
Below is my progress for the midterm. For my poster, I want to create a layout with fixed text on top and motion graphics in the middle. I started looking through OpenProcessing and tried to manipulate some codes I found there. 

I'm having issues with the text and adding more motion graphics objects in my poster so I'm going to see the TA some time next week. 

```
PFont myFont;
float theta=0;
color cor = color (255);

void setup(){
  size(600,800);  
  //String[] fontList = PFont.list();
  //printArray(fontList);
  myFont = createFont("Dita-Extrabold", 32);
  textFont(myFont);
  fill(32,60,229);
  text("!@#$%",100,100); //why does text disappear ._.
}

void draw(){
  theta+=.05; //speed of the movement
  background(#ffffff);
  stroke(cor);
  cor = color (random(255), random(255), random(255));
  translate(width/2, height/2);
  noFill();
  float r=180;
  for (float i=-0.5*PI;i<PI+0.5*PI;i+=0.01*PI) {
    beginShape();
    for (float j=-sin(i)*r;j<sin(i)*r+sin(i);j+=sin(i)*10) {
      curveVertex(j, cos(i)*r+sin(theta-(j/80))*abs(i*10));
    }
    endShape();
  }
}
```

##Midterm Ideas Update (Week 7) Tuesday, March 12th, 2019

I went to the Armory Show this past weekend to get inspired by the arts showcased there. Although I did see some impressive digital art, I was particularly fascinated by this artwork by a creative coder Tim Rodenbroeker. I stumbled upon this concept called ["Programming Posters"](https://vimeo.com/305336392) and I am thinking that this is what I want to do for the midterms. 

![](images/ahardiman_images/tim1.jpg)
![](images/ahardiman_images/tim2.jpg)
![](images/ahardiman_images/tim3.jpg)

For the midterms, I decided to make a programming poster inspired by Tim Rodenbroeker creations. I like digital design and I want to explore creating interactive visual designs through code. In order to do this, I need to look at how the artist use code to make interactive images on the digital poster. The artist uses Processing to create the posters and so I'm going to explore how to integrate the interactive aspect to it to my own. In addition to Processing, the artist also uses TouchOSC, which is described as "a simple application for any platform that sends floating-point-values to any Processing-application." I'm not sure how to use this program yet so I need to explore what it adds to the poster. 

Research Plan Overview:
<br>
1. Research the code and test it out <br>
2. Research about TouchOSC and test it out <br>
3. Reiterate <br>

<b>Week of:</b>

March 12th, 2019: Research

March 19th, 2019: Place objects (shapes, letters, etc) on the screen

March 26th, 2019: Focus on interactivity, how to make shapes move, change form, and such.


The artist also has a resource for programming that can be found [here](https://timrodenbroeker.de/resources/)

Below is the code Tim uses for rasterizing an image:
[blog post](https://timrodenbroeker.de/how-to-rasterize-an-image-with-processing/)


```
color FG = #111111;
color BG = #f1f1f1;
PImage img; 

void setup() {
  size(500, 700); 
  background(BG);
  img = loadImage("woman.jpg");
  img.resize(500, 700);
}

void draw() {
  background(BG);
  fill(FG);
  noStroke();
  float ratio = float(height)/float(width);
  float tilesX = map(mouseX, 0, width, 10, 100);
  float tilesY = ratio * tilesX;
  float tileSize = width / tilesX;
  for (int y = 0; y < img.height; y += tileSize) {
    for (int x = 0; x < img.width; x += tileSize) {
      color c = img.get(x, y);
      float b = map(brightness(c), 0, 255, 1, 0);
      pushMatrix();
      translate(x, y);
      rect(0, 0, b * tileSize, b * tileSize);
      popMatrix();
    }
  }
}
```

To take it further:

I also saw an interactive AR poster and tattoo (Tattoo!!?! Can you believe?) from [frog](https://www.instagram.com/frog_design/) design (under the SXSW Story Highlight). If time permitted, I would love to know how to take the digital poster to the next level. 


## Midterm Ideas (Week 7) Friday, March 8th, 2019
For the midterms, I'm thinking of making a regenerative art that corresponds to music. I was looking at @artxcode.io for inspiration and I'm definitely most intrigued by coders who are able to create art from code. I also always associate creative coding with the background of concerts. What I aim to do is recreating a concert experience. 

Inspirations: 
[1](https://www.instagram.com/p/BuEYvxkHgEp/)
[2](https://www.instagram.com/p/BttSs4MHdz6/)
[3](https://www.instagram.com/p/BtikVGTnmXt/)
[4 with Arduino](https://youtu.be/WDRFDdhdxvI)
[5 with Arduino](https://youtu.be/sscMHJ3QoYg)

Research Plan: 


1. Look up the creators and if possible, how they make them, what program was used
2. Also check OpenProcessing for inspiration
2. Keep testing it out on my own in Processing
3. If stuck, contact TA or classmate or Professor
4. Reiterate the process above

Next week, I have a workshop on the basics of physical computing with Arduino. It would be great to integrate the graphics from code and sync it to music. 


## Tuesday March 5th, 2019 (Week 6)

Last Thursday I went to see the TA for coding help. I didn't understand how to implement the array function for my game and he introduced me to class. So I started studying and practicing about class on the weekend and began my 4th assignment. 

I'm trying to make a grid with a button in the middle. Everytime the user presses the button either the grid increases or decreases. I want it to be random. I started using class for this and now I'm stuck on adding more than 2 objects in the program. 

## Saturday March 2nd, 2019 (Week 6)

Yesterday, something interesting happened. I played the DDR (Dance Dance Revolution) for the first time since I was a 13 years old. What was interesting to me however, was that I immediately thought of how the creator uses code to organize the game. When the arrows reach a certain point, it disappears and the score increased based on the accuracy of your steps. 

Before this class, I for sure, wouldn't think of a game this way so this was a huge revelation for me. Needless to say, my appreciation for game designers grew immensely.

## Tuesday February 26th, 2019 (Week 5)

This week's assignment for CC is to replicate a painting from the time period 1900-1975. I'm quite excited for this assignment since I already know how to arrange stuff on Processing. As I was looking through artworks from this period, I'm definitely inspired by Kandinsky's, Mondrian, and Josef Albers. I decided to go with Josef Albers first because I think it's better if I start small and then improve on that. 

The painting I replicated is titled <i> Full from Homage to the Square: Ten Works </i> by Josef Albers in
1962 

![](images/ahardiman_images/josefalbers.png)

![](images/ahardiman_images/albers_replicateprocessing.png)

## Monday February 25th, 2019 (Week 5)

Game Progress

Saw the TA today. He is crazy good. He makes coding looks effortlessly simple. Instead of using arrays, he told me it would be better suited to the game if I use class. We haven't covered Class topic during class (unless I'm not paying attention) but it's easier to understand and incorporate to my game. 


## Sunday February 24th, 2019 (Week 4)

Game Progress

I've been watching an absurd amount of The Coding Train in the past 2 days (not a good strategy) and I'm still stuck on my game. I can't figure out how to keep regenerating shapes so I decided to sought help to the TA. This will be my first time meeting the TA to help me with my game.


## Tuesday February 19th, 2019 (Week 4)

This past week I have been preoccupied with catching up schoolwork, especially for my coding class (as I am fully aware that I am probably very behind compared to my classmates). During the class last week, we learned about arrays, loops and more functions. Although I have some grasp on what arrays are for (i.e. lists), I still haven't figured out how to use them in context of my game. 

Buuuut, on a good note, ヾ(´▽｀;)ゝ I know how to make shapes, move, mouseclicked and released function, as well as some boolean expressions. Yay for me! (so proud of myself for making shapes move I kid you not) Oh, surprisingly, the textbook by Daniel Shiffman helps a lot. 
 
I'm still figuring out how to complete my game with regenerating shapes (visibility), integrating arrays function to the game, and leveling up. 
Σ(-᷅_-᷄๑)

## Tuesday February 5th, 2019 (Week 2)

My house was... bad. Let's not sugarcoat it–which means I need to spare more time for this class this week. It was very overachieving of me to sign up for 4 classes and grad colloquium this semester. I thought I would have handled it better but I definitely need to revise my study schedule and spend more time on learning processing. 

I might need to contact my friend to explain to me as if I'm a 10-year-old because I have no idea what is explained to me in class.  


## Tuesday January 29th, 2019 (Week 1)


Hello World!

I got my first taste of GitHub tonight. From first glance, it looks highly complicated and intimidating. Also because I know the hub is built for programmers–sort of like the Behance for codes. But here I am, finally taking Coding class that I dreaded for so long. Don't get me wrong, I think programmers/coders (what's the difference here someone please explain to me) are so cool and I assume a lot of them are really smart people–but maybe I just don't have the same passion as them? Maybe this class will change that. We'll see.

The program that we are learning for this class is Processing. I.. forgot what I learned from HTML and CSS, though I don't think it'll be helpful for this program. So.. For next week, we are supposed to draw a house with code. For someone with a modicum of experience or logic with the program, this might be super easy. Well, I'm dead.







