# Iris Chen's Creative Coding Journal

## Monday, May 13th

### Journal 32: final final final

Done! Finished everything and very satisfied with what I've created!

I wanted to extend my midterm sketch, which used the particle system and array to create patterns of lines, to make something more fun and dynamic. My goals were to:

* 1) add texture;  
* 2) add sound; 
* 3) use control P5 for interaction.

First two: checked. Unfortunately I didn't get to the third one. But that's ok—I've completed what I really really wanted to do and the work turned out pretty nicely. 

See final document: SpaceSimulation_ Final_Final.pde (wish we could embed video in markdown!)


## Thursday, May 9th

### Journal 31: Final Update - changing colors (Final_5.pde)

So today Phillip helped me create a class for the colors so I could make them change more subtly. We used a TriWave () class and the sketch has a fading effects!

![](images/ychen_images/Final 5_1.png)
![](images/ychen_images/Final 5_2.png)

However, I wanted to see if I can make them change to random colors over time. I will look at lerpColor() function and see if I can do it.


## Sunday, May 5th

### Journal 30: Final Update - changing colors and adding sound file (Final_4.pde)

Added a sound file to the sketch.

Also tried to change the colors so it's less eye-hurty. I tried to do it in two ways: 

* I just put the randomized colors in a mousePressed() function so that we can control it instead of having the colors flash crazily. This method works, but it's not ideal.

```
void mousePressed() {
  pcolor = color (noise(mouseY/50, 100)*250, noise(mouseY/50, 200)*100, noise(mouseY/50, 200)*200);
  p1color = color (noise(mouseX, 100)*100, noise(mouseX, 100)*150, noise(mouseX, 200)*350);
  println("Particles colors: " + pcolor, p1color);
}
```

* I wanted to see if I can make the colors change overtime. A lot of online resources use lerpColor()—didn't turn out good, the %—a bit too complicated to understand, frameCount/delay—sort of worked. The only problem with using frameCount/delay is that only two sets of colors appeared even though I set it to random.

```
color pcolorChange = color (noise(mouseY/50, 100)*250, noise(mouseY/50, 200)*100, noise(mouseY/50, 200)*200);
color p1colorChange = color (noise(mouseX, 100)*100, noise(mouseX, 100)*150, noise(mouseX, 200)*350);
```

What the sketch looks like at the moment:

![](images/ychen_images/Sky-0043.png)
![](images/ychen_images/Sky-0058.png)


## Thursday, May 2nd

### Journal 29: Final Update - adding noise (Final_3.pde)

So today Phillip walked me through adding the noise background to the sketch—the particles are now moving according to noise underneath the default background.

I tried to use ArrayList but it's more complicated than I thought...Although I looked at the example we did in class, I got confused by the section where I need to add more particles. Since I don't need a threshold (1/10.0), I changed it to width and other variables but it stopped showing the particles. 

```
void addRandomParticles(){
    if (random(1) < 1/10.0 ) {
    println("should create a new particle");
    particles.add(new Particle(width+25/2, random(0,height/2)));
  }
}
```

## Sunday, April 28th

### Journal 28: Final Update - adding lines between particles

Since my last try didn't work, I went back to my original inspiration, [Waves of light](https://www.teamlab.art/w/waves-of-light/), and wanted to see if I can add lines between the particles to show the movement. 

From Waves of Light:
> To visualize the waves, the behavior of the particles of the water was then extracted and lines were drawn in relation to the movement of the particles.


I would say it _kind of_ worked, but it's not what I was expecting...It is still missing that 3D texture I imagined and the particles would all being "squeezed" together.

Here's what I added to the codes (also in Final_2.pde):
 
```
void draw() {
  background (bgcolor);
  for (int i=0; i <total; i++) {
    for (int j=i+1; j<total; j++) {
      if (allparticles[i].distance(allparticles[j]) < maxDist) {
        stroke(pcolor);
        strokeWeight(1);
        allparticles[i].drawLine(allparticles[j]);
      }else if (allparticles[i].distance(allparticles[j]) > minDist){
        noStroke();
      }
      if (allparticles_1[i].distance(allparticles_1[j]) < maxDist) {
        stroke(p1color);
        strokeWeight(1);
        allparticles_1[i].drawLine(allparticles_1[j]);
      }else if (allparticles_1[i].distance(allparticles_1[j]) > minDist){
        noStroke();
      }
    }
  }
```
and in class Particle()

```
  void drawLine(Particle _n) {
    line(position.x, position.y, _n.position.x, _n.position.y);
  }

  float distance(Particle _n) {
    return pow(pow(_n.position.x - position.x, 2) + pow(_n.position.y - position.y, 2), 0.5);
  }
```
And the screenshots:

Lines:
![](images/ychen_images/Final_2_1.png)

Squeezed!
![](images/ychen_images/Final_2_2.png)


## Thursday, April 25th

### Journal 27: Final Update - changing particles' positions (not working)

The applyforce concept is till very confusing...so I tried to work on the codes from midterm project and changed the positions of the particles (in the movement section). Unfortunately it didn't work. Nothing showed up.

Here's what I added (also in Final_1.pde):

```
    for (int i = 0; i < total; i++) {
        float n = noise(x * 0.1, i * 0.02, frameCount * 0.2);
        position.x = map(n, 0, 1, 0, width);
        position.y = map(n, 0, 1, 0, height);
    }
```

## Monday, April 22nd

### Journal 26: Some examples

In the meantime, I saw these two examples on Open Processing that illustrate waves and texture without using arraylist. Will check these out as well.

* [Waves Fork But Now In Techicolor](https://www.openprocessing.org/sketch/698411) by Amarithecat
* [waves_fullscreen](https://www.openprocessing.org/sketch/689194) by Markus Ope

### Journal 25: Final Project Progress - Flocking

I've been sick in the past couple of weeks so I didn't have much time to work on the final project. However, I started watching Daniel's videos on [flocking and steering behaviors](https://www.youtube.com/watch?v=JIz2L4tn5kM&list=PLRqwX-V7Uu6YHt0dtyf4uiw8tKOxQLvlW) after getting feedback from the pitch presentation. 

I was also looking at the [flocking](https://processing.org/examples/flocking.html) example on Processing and noticed that it's using an arraylist, which I am not familiar with. It also starts to get a bit confusing when applyForce comes in.

```
  void applyForce(PVector force) {
    // We could add mass here if we want A = F / M
    acceleration.add(force);
  }

  // We accumulate a new acceleration each time based on three rules
  void flock(ArrayList<Boid> boids) {
    PVector sep = separate(boids);   // Separation
    PVector ali = align(boids);      // Alignment
    PVector coh = cohesion(boids);   // Cohesion
    // Arbitrarily weight these forces
    sep.mult(1.5);
    ali.mult(1.0);
    coh.mult(1.0);
    // Add the force vectors to acceleration
    applyForce(sep);
    applyForce(ali);
    applyForce(coh);
  }
```

In the next couple of days I will try to work on the flocking example and use it in my sketch.

## Monday, April 15th

### Journal 24: Video export

Today I tried to export somework using the video export library available on Processing.org. However, the ffmpeg file didn't work at all which also prevented me from actually exporting. 

```
VideoExport error: Ffmpeg failed. Study /Users/yuantingchen/Documents/Processing/libraries/VideoExport/examples/interactive/ffmpeg.txt for more details.

```
I tried unzipping the ffmpeg file following the instructions but there was no application set to open it.

However, I was able to find Daniel's tutorial on [How to render Processing sketch as a movie](https://www.youtube.com/watch?v=G2hI9XL6oyk&t=18s) and successfully made a quicktime video. The sketch I saved is the pixels exercise with the shimemring effect I mentioned in the previous journal. Also submitted in this week's homework folder!

This method works, but I feel like it's taking a lot of space with all the output images and the video file. Would the video export library be more convenient? 

## Sunday, April 14th

### Journal 23: Pixels

I've been watching Daniel's videos on [pixels](https://www.youtube.com/watch?v=j-ZLDEnhT3Q&list=PLRqwX-V7Uu6YB9x6f23CBftiyx0u_5sO9&index=5) and I really want to re-create the "shimmering" effect he did for his example on the assignemnt this week.

Shimmering effect:

```
PImage img;

void setup() {
  size(640, 360);
  img = loadImage("redboat.JPG");
}

//shimmering ish
void draw() {
  for (int i = 0; i<100; i++) {
    float x = random(width);
    float y = random(height);
    color c = img.get(int(x), int(y));
    fill(c, 20);
    noStroke();
    ellipse(x, y, 16, 16);
  }
}

```
A quick screengrab of it:

![](images/ychen_images/shimmering.png)

However, I wasn't able to add it to the assignment—strill trying to figure out in what function I should put this.


## Monday, April 8th

### Journal 22: Final Project Brainstorm

For the final project, I want to add some texture to my midterm project as well as sound/background noise. 

Today I looked up some examples that have some sort of 3D effects.

- [Dream Space Rain](https://www.openprocessing.org/sketch/378708) by Konstantin Makhmutov
- [Wandering in Space](https://www.openprocessing.org/sketch/492680) by R.M



## Sunday, April 7th

### Journal 21: Final Project Brainstorm

In the past couple days I've been thinking what I want to do for the final project. I know that I want to build on the midterm—using particles and creating a flowing pattern—but I don't know what direction I want to take. 

I was browsing some of the sites I usually get my inspiration from, and found an installation named **Waves of Light** by [teamLab](https://www.teamlab.art/). It's a 3D simulation of running water inspired by Japanese painting. 

**Waves of Light**
![](images/ychen_images/waves.jpeg)

[See the video here](https://www.teamlab.art/w/waves-of-light/).

This is a large installtion done by teamLab. I couldn't find any information on what programs they use. But they very briefly explain the creation of this piece:

> The movement of waves in water is simulated in a computer-generated three-dimensional space. The water is expressed as a continuous body after calculating the interactions of hundreds of thousands of particles. To visualize the waves, the behavior of the particles of the water was then extracted and lines were drawn in relation to the movement of the particles. The wave created in a 3-D space is then turned into an artwork in accordance with what teamLab refers to as ultrasubjective space.

Creating this simulation is definitely too complicated for me as of now, but I was thinking to turn my midterm project into a flowing pattern that's in a three-dimensional space. Perhaps adding some texture. Or perhaps I could also add a background music—some kind of white noise of water—to complement the visual.


## Sunday, March 31th

### Journal 20: Midterm Update - "tails"

Tried to fix the tails by changing the angle of moving particles! It was orignially ***noiseScale** which is 800. I changed it to ***10** and the tails are significantly reduced. However, the problem is that the particles also stopped re-appearing.

```
float angle = noise(position.x/noiseScale, position.y/noiseScale)*10;
```

No tails, but we don't get more particles. This is a screenshot after everything stopped running:

![](images/ychen_images/midterm3_stop.png)

#### 


## Thursday, March 28th

### Journal 19: Midterm Update - color

Played with the color.

```
  void changeColor() {
    if (mouseY > 0 && mouseY < height) {
      pcolor = color (noise(mouseY/50,100)*300,noise(mouseX/50,200)*300,noise(mouseY/50,300)*255);
    } else {
    }
  }
```

Got this.

![](images/ychen_images/midterm3color.png)

Will experiment more.


## Wednesday, March 27th

### Journal 18: Midterm Update - mini milestone

So...I was really struggling with the arrays since my codes wouldn't show the multiple particles I was imagining. I felt like I didn't fully understand how arrays work so I went back to Daniel's videos ([arrays](https://www.youtube.com/watch?v=NptnmWvkbTw&list=PLRqwX-V7Uu6bO9RKxHObluh-aPgrrvb4a) & [class](https://www.youtube.com/watch?v=XwfOVFelLoo)). 

I started with just 2 objects and followed along with Daniel's example. I was finally (finally) able to make them appear. See here:

```
int total = 2;
int noiseScale = 800;
float radius = 5;
Particle p;

Particle [] allparticles = new Particle[total];

void setup() {
  size (500, 500);
  background (0);
  frameRate(500);

  allparticles[0] = new Particle();
  allparticles[1] = new Particle();
}

void draw() {
  allparticles[0].move();
  allparticles[0].touchedEdge();
  allparticles[0].display();

  allparticles[1].move();
  allparticles[1].touchedEdge();
  allparticles[1].display();
}

class Particle {
  PVector position;
  PVector velocity;
  PVector direction;
  PVector acceleration;
  float speed = 0.5;

  Particle () {
    float x = random(width);
    float y = random(height);

    acceleration = new PVector(0, 0);
    velocity = new PVector (0, 0);
    direction = new PVector(0, 0);
    position = new PVector (x, y);
  }

  void move() {
    float angle = noise(position.x/noiseScale, position.y/noiseScale)*noiseScale;
    direction.x = cos(angle);
    direction.y = sin(angle);
    velocity = direction.copy();
    velocity.mult(speed);
    position.add(velocity);
  }

  void touchedEdge () {
    if (position.x > width || position.x <0 || position.y > height || position.y <0) {
      position.x = random (5, width);
      position.y = random (5, height);
    }
  }

  void display() {
    noStroke();
    smooth();
    fill(255);
    ellipse(position.x, position.y, radius, radius);
  }
}

```

And then I started adding for loops so I could have more particles...and it worked!! See here:

```
int total = 20;
int noiseScale = 800;
float radius;
//Particle p;

Particle [] allparticles = new Particle[total];

void setup() {
  size (500, 500);
  background (0);
  frameRate(500); //to speed up the movement

  //for the size of the moving particle
  for (int a = 0; a < total; a++) {
    radius = map (a, 0, total, 1, 2);
  }

  //setting up multiple particles
  for (int i=0; i <total; i++) {
    allparticles[i] = new Particle();
  }
}

void draw() {

  allparticles[0].move();
  allparticles[0].display();
  allparticles[0].touchedEdge();

  //allparticles[1].move();
  //allparticles[1].display();
  //allparticles[1].touchedEdge();
  //background (0);
}

class Particle {
  PVector position;
  PVector velocity;
  PVector direction;
  PVector acceleration;
  float speed = 0.5;

  Particle () {
    float x = random(width);
    float y = random(height);

    acceleration = new PVector(0, 0);
    velocity = new PVector (0, 0);
    direction = new PVector(0, 0);
    position = new PVector (x, y);
  }

  void move() {
    float angle = noise(position.x/noiseScale, position.y/noiseScale)*noiseScale;
    direction.x = cos(angle);
    direction.y = sin(angle);
    velocity = direction.copy();
    velocity.mult(speed);
    position.add(velocity);
  }

  void touchedEdge () {
    if (position.x > width || position.x <0 || position.y > height || position.y <0) {
      position.x = random (10, width);
      position.y = random (10, height);
    }
  }

  void display() {
    noStroke();
    smooth();
    fill(255);

    ellipse(position.x, position.y, radius, radius);
  }
}

```
Here's the screenshot of the result:

![](images/ychen_images/midterm3.png)

I noticed that some of the paths overlap each other and that a lot of the original start points have this tail-like look—trying to figure out how to fix it.

**What's next:**

- Fix the "tails," if I can.
- Change the colors of the particles. I also want to change the overall color as the mouse moves around.
- Try to make the lines avoid the mouse as it moves/drags. I am still looking at the codes Che-yu helped me and working with the "related distance" he mentioned.


## Monday, March 25th

### Journal 17: Midterm Update

It's been a while since I worked on the project because of spring break. Today I met with our GA Che-yu and asked about the particles system and noise. I don't know why but these two concepts (especially noise) are very abstract to me. 

This is what I had so far trying to figure out the motion. No arrays yet.

```
float total = 100;
float noiseScale = 800;
float radius;
Particle p;

void setup() {
  size (500, 500);
  background (0);

  p = new Particle(new PVector(random(width), random(height)));
}

void draw() {
  noStroke();
  smooth();
  fill(255);
  for (int i=0; i<total; i++) {

    radius = map(i, 0, total, 2, 4);
  }

  p.move();
  p.display();
}

class Particle {
  PVector position;
  PVector velocity;
  PVector direction;
  PVector acceleration;
  float speed = 0.4;

  Particle (PVector l) {
    acceleration = new PVector(0, 0.05);
    velocity = new PVector(random(-1, 1), random(-2, 0));
    direction = new PVector(0, 1);
    position = l.copy();
  }

  void move() {

    //float angle = noise(time)*noiseScale;
    float angle = noise(position.x/noiseScale, position.y/noiseScale)*noiseScale;
    direction.x = cos(angle);
    direction.y = sin(angle);
    velocity = direction.copy();
    velocity.mult(speed);
    position.add(velocity);
  }

  void display() {
    //fill(255,0,0);
    ellipse(position.x, position.y, radius, radius);
  }
}
```


I originally wanted to add interaction—all the lines avoiding the mouse when it's moving on the screen. Che-yu showed me how to do it on p5.js. Essentially it's about creating the distance. I will still need to do that in Processing.

```
		let mouseVec = createVector(mouseX,mouseY);
		let dd = p5.Vector.dist(mouseVec,this.pos);
		if ( dd<300){
			this.pos.add ( mouseVec.sub( this.pos ).normalize().mult(-100/dd) )
		}
		this.pos.add(this.vel);
```

But it turned out that once the lines avoid the mouse, it wouldn't go back to the original place. It actually looks very messy.

![](images/ychen_images/movingfailed.png)



## Friday, March 15th

### Journal 16: Midterm Update 

I tried to incoporate the idea of time += increment into making the moving lines/pattern (similar to [Junyi Zhou's Starry Night](https://www.openprocessing.org/sketch/577742)), but it didn't work.

```
float total = 100;
float noiseScale = 800;

Particle [] allp = new Particle[100];

void setup(){
  size (500,500);
  background (21,8,50);
  
  for (int i=0; i<allp.length; i++){
   allp [i]= new Particle();
  }
}

void draw(){
  
  for (int i=0; i<allp.length; i++){
    //p[i] = new Particle();
    //Particle p = new Particle();
    Particle p = allp[i];
    p.move();
    p.display();
  }
  //float radius = map(i,0,total,2,4);

  //fill(69,33,124);
  
}

class Particle{
  PVector location= new PVector(0,0);
  PVector velocity= new PVector(0,0);
  PVector direction= new PVector(0,0);
  
  Particle (float x, float y){
    //float x;
    //float y;
    //float x = location.x;
    //float y = location.y;
    location.x=x;
    location.y=y;
    //location =x;
  }

 
  void move(){
    float time =0;
    float increment = 0.01;
    
    time = time + increment;
    
    float angle = noise(time)*noiseScale;
    location.x = cos(angle);
    location.y = sin(angle);
  }
  
  void display(){
    stroke(0);
    strokeWeight (2);
    fill(127);  
    ellipse(location.x, location.y, 12, 12);
  }
}
```


## Thursday, March 14th

### Journal 15: Learning about noise

Today I watched several Daniel Shiffman's videos trying to understand noise, map and more on arrays.

After watching the tutorials, I think I (sort of) figure out what noise is and how it works. 

```
float t=0;
float noiseScale = 400;

void setup(){
  size(600,400);
  //background(0);
  //frameRate(10);
}

void draw(){
  background(0);
  noStroke();
  fill(255);
  smooth();
  
  t=t+0.01; //time and increment
  
  float x = noise(t)*noiseScale;
  //x = map(x,0,1,0,width)
  ellipse(x,height/2,40,40);

}
```

## Tuesday, March 12th 

### Journal 14: Processing Libraries

In the past couple days I downloaded some processing libraries—Control P5, Geomerative and ToxiClibs—and started to play around with them. 

There were some problems at the beginning: none of them was running even though I placed them into the "libraries" folder in Processing based on the instruction. After asking in the slack channel I put them in the sketch and they started to work.

However, there were still some issues with Geomerative. I imported the library to sketch and then tried to run the example "createStar" but it showed errors.

![](images/ychen_images/geomerativeissue.png)

Not very sure what the rgeom library is...couldn't find it on Processing.org.

## Monday, March 11th

### Journal 13: Research Presentations—Jer Thorp & Red Paper Heart

I did some research on Jer Thorp and Red Paper Heart for this week's presentation. 

[**Jer Thorp**](https://www.jerthorp.com/ 
) is a Canadian data artist currently based in NY. I chose two of his work: Just Landed - 36 Hours (2009) and 9/11 Memorial: Names Placement Algorithm (2011). 

- [Just Landed - 36 Hours (2009)](http://blog.blprnt.com/blog/blprnt/just-landed-processing-twitter-metacarta-hidden-data) 

![](images/ychen_images/jerdata.jpg)

I chose this because Dan Shiffman mentioned this work in one of the introduction videos and this is pretty much done in Processing. Jer took tweets that have the phrases 'just landed in...' or 'just arrived in...' and extracted their locations using MetaCarta's Location Finder API as well as their home locations on Twitter profile. He then built a 3D map showing the travel history of the tweet/data.

- [9/11 Memorial: Names Placement Algorithm (2011)](http://blog.blprnt.com/blog/blprnt/all-the-names)

![](images/ychen_images/911name_1.png)
**9/11 Memorial**

![](images/ychen_images/911name_2.png)
**Custom Software Tool**

This work suprised me because I never thought that algorithm was behind the name placement at the 9/11 Memorial. There were nearly 3000 names and almost 1500 “meaningful adjacency” requests by family members of the victims. He used a custom software tool built in processing which allowed him and architects to view the layouts in different modes, groups and affiliations.

[**Red Paper Heart**](https://redpaperheart.com/) is an interactive art studio in Brooklyn, NY. They're a group of designers, creative coders, animators, engineers and developers creating fun experiences by using objects, spaces and of course, people! RPH really focuses on the feelings and emotions they want to evoke and start their projects from there.

The work RPH produces is definitely more hybrid, so I chose two different types of projects to present.

- [Pinball Performance (2016)](https://redpaperheart.com/work/pinball)

![](images/ychen_images/pinball.jpg)

Playing pinball not just a game but also a performance. They took vintage pinball machines and reinvented them by installing sensors inside. Player can use all the pins, plungers and flipper-hits to trigger custom sounds and artful animations on monitors positioned around the machine. All the art, colors, sound match the intensity of how you’re playing it!


- [Remember (2013)](https://redpaperheart.com/work/remember)

![](images/ychen_images/rose.jpg)

Inspired by classic wooden push toys, _Remember_ is a combination of physical computing, typography, design, engineering, and coding. To play with this, people would wear a headset-like monitor, which is a MindWave device that detects the brain activity and translate into string tension, and control the way the pieces move. Magic—chilhood dreams come true.


## Saturday, March 9th

### Journal 12: The Armory Show!

I went to the Armory Show today and saw lots of artwork done in different media. Based on what I proposed for the midterm project, I found some inspiration/references that I could consider while working on the midterm.

Before going into the references, when I saw Josef Albers's interaction of colors, I immediately thought of the assignment I did on reproducing Mark Rothko's paintings. I could totally make this using Processing now.

![](images/ychen_images/as1.jpg)
**Josef Albers**

If I decided on creating brush stroke pattern, this would be the actual brush storke shapes to use in the project.

![](images/ychen_images/as2.jpg)
**Forgot to Note the Name of the Artist (Sorry!)**

Sol LeWitt's _Wavy Brushstrokes_ shown in the two images below resemble the movement that I would like to use in the project. They are somewhat similar to [Junyi Zhou's Starry Night](https://www.openprocessing.org/sketch/577742) I mentioned in the previous journal entry.

![](images/ychen_images/as3.jpg)
**Sol LeWitt**

![](images/ychen_images/as4.jpg)
**Sol LeWitt**

This piece below by Larry Poons (acrylic on canvas) 

![](images/ychen_images/as5.jpg)

Last but not least...spotted this cutie at one of the booths!

![](images/ychen_images/asdoggie.GIF)


## Thursday, March 7th

### Journal 11: Midterm Project Proposal


In our previous class I mentioned my video project on sound, but at this moment I really wanted to keep it the same way without inserting images since it may take away part of the meaning of this video. 

So...I definitely want to work on something art-related for the midterm project. After going through my journals, I am considering working on **pattern design**. 

Here’s the leaves pattern I mentioned in my one of my journal entries.

![](images/ychen_images/Leaves.gif)

[*Fluid Leaves*](http://reinoudvanlaar.nl/project/leavespattern/) is done by **Reinoud van Laar**, who utilizes Processing to produce variable printing results in different design one at a time. These patterns simulate the movement of tea as it steeps. The Processing libraries he used are Geomerative, ControlP5, Toxiclibs, Mesh.

He used a program in Processing to set the strucutre of the basic forms. Does this "program" exist in Processing or do we have to make one?

![](images/ychen_images/leaves2.gif)

And to create the fluidity/movement, he used 'springs' and 'toxiclibs' in the Processing libraries as well as [a sketch on openprocessing](https://www.openprocessing.org/sketch/197). 

![](images/ychen_images/leaves3.gif)


To be very honest, I would be happy and satisfied if I could make something similar to van Laar's work. An aesthetically pleasing pattern design for this midterm project—not too ambitious but still doable 🤔?

In terms of patterns, I want to evolve from making circles/balls into making more complex shapes. Here are some of my initial thoughts:

* Fireworks
* Brush strokes (monochrome vs. different colors)
	* Similar to [Junyi Zhou's Starry Night](https://www.openprocessing.org/sketch/577742), but with actual brush storke shapes
* Movement of paint and brush in Van Gogh’s Starry Night

I really enjoy looking at people’s sketches on openprocessing.org, especially the ones using [the particle system] (https://www.openprocessing.org/browse/#). I am wondering if I can use the particle system in the midterm project. 

Last but not least, I am going to the Armory Show on Saturday and I want to see if I can get any inspiration from there. 



## Tuesday, March 5th

### Journal 10: Assignment Challenges—Buttons/UI "Game"

My UI "game" works like this: let the circles run for a bit, then when you click on the center square (aka button), the circles would stop running one at a time. The first challenge I had to make the button change to a hightlight color in gray. I thought that I could just use if statement like this...but it didn't work.

```
//square meaning the center button
void square() {
  noFill();
  stroke(51);
  strokeWeight(20);
  rectMode(CENTER);
  rect (width/2, height/2, 100, 100);

  //tried to make a hightlight color when mouse position over it
  color rectColor = color (51);
  if (mouseX >= (width/2 - 50) && mouseX <= (width/2 + 50) && 
    mouseY >= (height/2 - 50) && mouseY <= (height/2 + 50)) {
    fill(rectColor);
  }
}
```
**Without the highlight color:**

![](images/ychen_images/buttons-2921.png)

And then I found some examples on Processing and used it. It didn't work the way I wanted to but it gave me something else. When I click on the button, it actually changes to a random color (I don't think it corresponds to the color of the circle that stops at the same time).

**With different colors:**

![](images/ychen_images/buttons-0489.png)

I decided to go for the first option because I learned how to do the fading effects and I want to keep it there.

The second challenge was that when I tried to increase the number of circles everytime I click (i.e., total = total + 1), _ArrayIndexOutOfBoundsException_ shows up and stops the game. I tried to change the total number or i's initial value in the for loops, but none of them was working. If I just decrease the number of circles it works just fine.

### Journal 9: Discovery—OpenProcessing.org

When I was looking for inspiration for this assignment, I found [openprocessing.org](https://www.openprocessing.org/), which I thought was really cool. A lot of people submit their sketches to the website and others can all take a look at them. I was first inspired by the project named **Frozen Brush** by [Jason Labbe](https://www.openprocessing.org/sketch/413567) who used the particle system in this work. I actually tried to do it but it seems a bit too much for me to take at this moment. Here're some screenshots of his work.

**When you click and drage the mouse:**

![](images/ychen_images/JL1.png)

**And when you press any key to change the fill/stroke:**

![](images/ychen_images/JL2.png)




## Tuesday, February 26th

### Journal 8: Assignment Challenges—Reproducing Art

This week's assignment is by far the most challenging one 😥...Challenges include:

1. Using arrays to create different values of hue, saturation and brightness;
2. Including different color schemes and complementary colors (relate to #1?);
3. Class (I think I got the basic idea, but want to try again with more rectangles).

I used [Mark Rothko](https://www.guggenheim.org/artwork/artist/mark-rothko)'s work as a first attempt to this assignment. A marjority of his work includes color fields and color blocks on the canvas. Below is his original artwork [**UNTITLED**](http://www.artstor.org/collection/mark-rothko-collections-kate-rothko-prizel-and-christopher-rothko),1967.

![](images/ychen_images/MR1.jpg)

And with some codes I was able to produce some of the drawings below:
 
![](images/ychen_images/MR-096.png)   ![](images/ychen_images/MR-198.png)

I wanted to use arrays to sort out different values for hue, saturation, and brightness for the colors of the background and the two rectangles, so they can produce colors like complementary colros or different color schemes and so on. However, I've been having trouble with writing the arrays (I looked up various examples online as well as on Generative Design but I think I got distracted and confused by them). I haven't included this attempt of color changing in the assignment yet. I would like to fix this (with a fresh mind) at a later time.

Meanwhile...I actually tried to remake Sonia Delaunay's work, but I was stuck at the beginning where I wanted to group the semicircles together so they could change colors together. 

**Sonia Delaunay**

![](images/ychen_images/sonia.jpg)


**Mine:**
Colors are random because I haven't gone that far yet...

![](images/ychen_images/notsonia.png)


### Journal 7: Discovery—thedotisblack on YouTube

While I was struggling through this assignment, I discovered this YouTube channel named **thedotisblack**, which is an addition to the platform/website [[the dot is black]](https://thedotisblack.com/). It was created by David Mrugala, a German architect, designer and educator, in 2014, and produces generative drawings with Processing!! 

**Here are some examples of his work.**

![](images/ychen_images/dot1.jpg)

![](images/ychen_images/dot2.jpg)

I watched his video [How to draw with code | CIRCLE RAYS (Made with Processing)](https://youtu.be/UZoVBMgzULk) which taught me about pushMatrix, popMatrix, and saveFrame. Although I only used saveFrame in my current version of Assignment 03, I thought this was really helpful at the beginning looking at how to create generative drawings. Here are the codes for this video.

```
void setup() {
  size(800, 800);
  background(#eeeeee);
  //noLoop();
}

void draw() {
  background(#eeeeee);
  translate(width/2, height/2);
  for (int n=0; n<3; n++) {
    stroke(random(255), random(255), random(255));
    for (int i=0; i<360; i+=1) {
      float x = random(50, 150);
      float y = random(150, 350);
      pushMatrix(); 
      rotate(radians(i));
      strokeCap(CORNER);
      strokeWeight(4);
      //rect(x,y,55,55);
      line(x, 0, y, 0);
      popMatrix();
    }
  }
  saveFrame("frames/####.jpg");
}

void keyPressed() {
  redraw();
}
```
And here's a screenshot from the video showing the drawings that can be made with his codes.

![](images/ychen_images/dot3.png)


## Tuesday, February 19th

### Journal 6: Discovery—Enso by teamLab

"Enso is the Zen practice of drawing a circle with a single brush stroke," as teamLab's website introduces. I came across this artwork as I was browsing the exhibitions by [teamLab](https://www.teamlab.art/about/), which is an interdisplinary group of artists and technologists who work with art, tech, design, and the natural world. This particular artwork [Enso](https://www.teamlab.art/w/enso/) depits the calligraphy in a three-dimensional form in which viewers can experience the space and traces of the brush stroke. Very Zen and cool!

**2D image**
![](images/ychen_images/enso1.jpeg)

**On screen**
![](images/ychen_images/enso2.jpeg)


### Journal 5: Assignment Challenges—Making a Game

This week I tried to modify my game to make it more complete, but I had two major challenges. I had a hard time putting in a collision detection engine for the balls that are moving. The two objects are sometimes (or most of the time) overlapping. Another challenge is to use the noise() function to make the balls moving more randomly. These two problems might be related?

![](images/ychen_images/game.png) 

## Tuesday, February 12th

### Journal 4: Discovery—Mary Huang's CONTINUUM

![](images/ychen_images/huang.jpg)

Working with code and form, Mary Huang used Processing to create ready-to-wear clothing and haute couture pieces. Huang developed the concept of [CONTINUUM] (http://www.rhymeandreasoncreative.com/portfolio/index.php?project=continuum), which uses computational design to create customized clothing based on one’s personal measurements. Processing (or the custom software she developed through Processing—which I am not sure about) allows the user to draw a dress and turn it into a 3D model. I came across Huang’s projects in one of Daniel Shiffman’s introduction to Processing videos and I was interested in the idea of how the project allows individuals to participate in the design process. However, I was surprised that not a lot of people have discussed Huang’s work as well as the combination of technology and fashion.

### Journal 3: New Technique—Moving Patterns

I’ve always wanted to know how to create a moving pattern in which the objects are constantly changing their shapes (mostly in an aesthetically pleasing way). It could be basic geometric forms or common objects that continue to have different forms, rotations, moving directions, etc. I saw the programmed wall art by [Casey Reas] (https://whitney.org/audio-guides/1988?language=english&type=general&night=false&stop=7) at the Whitney Museum of American Art (audio guide #611). Casey Reas et al. also produced [another programmed project] (https://whitney.org/exhibitions/software-structures) similar to the one above.

**Casey Reas (b. 1972), {Software} Structure #003 B, 2004 and 2016.**

![](images/ychen_images/casey.png)

Given that I didn’t have any experience in coding, I am assuming that it involves a lot of coding in shapes and defining the range of variables that control those shapes and patterns. I am still researching and learning how these works are done!

Here's a cool example of [leaves pattern] (http://reinoudvanlaar.nl/project/leavespattern/) on Processing's archives.

![](images/ychen_images/leaves.gif)


## Tuesday, February 5th

### Journal 2: Inspirations

Most of my inspiration comes from social media, particularly Instagram. I often browse different accounts related to art, digital media, design, etc. I also keep a mobile app called Eyepetizer, which I think is in Chinese only, but it includes some interesting creative videos, mini-documentaries, music videos, commercials, and animation. I recently discovered two websites that offer some creative designs and projects. They are [Ads of the World] (http://adsoftheworld.com) and [Motionographer] (http://motionographer.com).

### Journal 1: Why am I taking this course?

I am taking the Creative Coding course because this would be an important creative skill to have as I am considering doing something related to digital media and marketing after I graduate. I have been wanting to learn to code in my undergraduate school but I did not have a chance to do so. So here I am. I have no experience in coding or programming prior to coming to this course, but I took a graphic design course last year and started to get into video editing this past December. 

By taking this course, I want to gain a basic understanding of what coding does and how it can complement (or maybe construct) the work I do in the future. Although we will be learning Java in most class sessions, I would like to acquire and carry on with the skills of learning different coding languages, which I believe is transferable.
