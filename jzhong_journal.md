# James's Creative Coding Journal

## February, 12nd
### War Fan by Effy Fan

`Watch the video; Video starts at 2:09:00` 

[![Alt text](https://img.youtube.com/vi/9B7zU-yyLAk/0.jpg)](https://youtu.be/9B7zU-yyLAk?t=7744) 

This is a project done by Effy from NYU's ITP program. 

The name of the project is "War Fan." 

As for how I understand it, she designs it as a musical instrument. When the player moves or opens/closes the "fan" in certain directions, it will trigger the gyroscope to send a signal which will become a midi signal. Effy used MacMSP and some sort of coding to communicate with the gyroscope on the "Fan".

I can contact Effy for her original code or her complete program is anyone is interested in studying it.

## Challenges
When I was working on assignment 2, I tried to make it more complicated than I needed to. I added a margin to display shapes and texts around the actual program. Initially, I was trying to make the shapes move horizontally, which I believe can be done by changing the Y value of the program. 

```
float x, y;
float x1, x2, y1, y2, shapeSize, stepY;

void setup() {
  //set screen size
  size(700, 700);
  //set background color
  background(0);

  x=width/32;  //reference point x-axis
  y=height/8;  //reference point y-axis
}

void draw() {
  //some background
  background(0);

  //set up play area
  stroke(255);
  strokeWeight (2);
  noFill();
  rect (width/8, height/8, width*6/8, height*6/8); 

  //playarea parameters
  //left:x=width/8;
  //top:y=height/8;
  //right:x=width*7/8;
  //bottom:y=height*7/8;

  //display background text
  String message = "Hello, Welcome to NYU Bouncy Ball";
  String message2 = "Click on the Play Area to Drop the NYU Ball";
  textAlign (CENTER);
  textSize (18);
  fill(255);
  text(message, width/2, height/12);
  text(message2, width/2, height*11/12);


  //some art/shapes in margin

  //left side
  //initialize variabyles
  shapeSize=width/16; //all shapes have same width&height
  //increments
  stepY=5;
  //start shapes
  noStroke();

  //shape #1

  //set location
  x1=x;
  x2=x+shapeSize;
  y1=y;
  y2=y+shapeSize;
  //draw shape
  fill(random (256), random (256), random (256));
  quad(x1, y1, x2, y1, x1, y2, x2, y2);
  //incremental motion
  y=(y+stepY);
  if (y < shapeSize) {
    stepY = -stepY;
  }
  if (y > height-shapeSize) {
    stepY = -stepY;
  }
}

```

It works with the `%` wrapping but I wanted it to bounce with the `if()`.

## February, 5th
### About Myself
My `"real"` name is Shuai Zhong, but I've been called James since first grade in elementary school. I went to a bilingual school in Guangzhou China, and the English teacher who came from the United States wanted to give everybody an English name (for his own convenience, I think). And that is how I became James. After I graduate from high school in China, I went to the University of Pittsburgh for my BA, communication major with a music minor. 

I am currently a second-year graduate student, and I am pursuing my Masters' degree in Steinhardts' Media, Culture, and Communication program. Our program is very academic, so there isn't much creative work to demonstrate from my major. However, I am interested in Music Production, and I produced a SoCa song in 2018 with two buddies of mine. The song is called [Sa Ka Fête (click me to listen!)](https://www.youtube.com/watch?v=VirrP0oWn-g). Listening back to the song, I did not do well on mastering and would like to work on it again if I got a chance.

During this class, I am interested in strengthening my coding skills and possibly incorporate creative coding with my interests in Music and New Media. 

## What Inspires Me
For my music projects, I am inspired by mostly acoustic music. When I write music, I am interested in using acoustic music or electrically amplified instruments instead of electronically synthesized instruments. I am not experienced in visual content, however, so I mostly draw my standards from movies, television shows, and YouTube videos. A lot of YouTube creators are very talented and have a very high standard in video and audio qualities. Some even use 4K or even 8K qualities to make their videos, but I am not sure if that will be related to what we will explore in this class.

I am also trying to read more contemporary novels and short passages, which might give me new perspectives. I like narratives by Japanese novelists such as Higashino Keigo and Murakami Haruki because they have very special techniques in describing minor details that Western authors might look past.


---
trying to type something here