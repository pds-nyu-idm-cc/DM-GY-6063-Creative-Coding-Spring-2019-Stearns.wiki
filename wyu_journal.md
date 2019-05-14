# Wen Yu's Creative Coding Journal

## Saturday May, 12th

Hope I can finish the game tonight :)

After finding the music, what I need to do is to use the right library to import the music. However, I never thought the problems would happen again.

### SoundFile

I have a really disappointed experience with the use of soundfile.
As I learned from the reference

```
import processing.sound.*;
SoundFile file;

void setup() {
  size(640, 360);
  background(255);
    
  // Load a soundfile from the /data folder of the sketch and play it back
  file = new SoundFile(this, "sample.mp3");
  file.play();
}      

void draw() {
}
```

source from [here](https://processing.org/reference/libraries/sound/SoundFile.html).

The problem is that when I follow the step of it, the project just **broken down**, and my computer keeps **beeping noise**. Like this
![](images/wyu_images/break1.png)

And I am really sure what I am done is **right**

![](images/wyu_images/break3.png)

As a result, I just give up using the `SoundFile` library and try to find a new one.

And I found the one which is perfect for my game: `minim`

### Minim

`minim` is really easy to use! Just like load a `image` from the processing
 
For example

```
import ddf.minim.*;
Minim minim;
AudioPlayer groove;
```
```
void setup(){
  minim = new Minim(this);
  groove = minim.loadFile("groove.mp3", 2048);
  groove.play();
  }
```
source from [here](http://code.compartmental.net/minim/audioplayer_method_pause.html).

I really like this library because when I used it to add the music, it worked.

But the problem is that how I can use those functions to keep the music rewind when the game restart. And I have to try it by myself, cz none of examples shows this problem. 

I used the function `groove.pause()` with no effect and I do not know why it cannot control of the music.
and I decided to use `groove.close()`at the end code of the function of `startscreen()`

When I pressed the start botton to change to the play screen. It **worked**, the music can change to the next one and stop!

Hope I can finish it tonight.

## Friday May, 10th

Starting to do some final work for my project.
Today's job is to add the background music to the game.
However, this process is harder than I thought before.

###Music

When I start to add the music, the **biggest** problem just appeared. 

I **cannot** find the music of the format of `.wav`

I tried to use the format of `.mp3`, but it **doesn't** work

What the processing gave me is just the **noise** of my music 😢. After I searched the internet for a while, I found the same problem from others. And he is nice to give me the advice：

![](images/wyu_images/note1.png)

When I see the **"The program only accepts mono"**, I decide to give up using `.mp3` and try to find the `.wav` 


Also, on the reference page of the processing, it also gives the advice of not recommend to use the `.mp3` format.

![](images/wyu_images/note4.png)

However, the problem is that there is almost no background music that I need in my game, I feel so terrible and spend like **2 hours** to search for the music.

I finally found the music in one Chinese music website, and it is surprisingly helpful cz it has **classified music** and really easy for people to search what they want. The only problem is that you need learn Chinese to use it.

![](images/wyu_images/website1.png)

![](images/wyu_images/website2.png)
 
Here is the [LINK](http://www.aigei.com/).

Of course at the end of the day I got enough music for me to use in the game.

## Sunday May, 5th

Today I finish the demo of my game, and I really add a lot of things.

* the control keys of the game: use `W`,`S` to control the bird moving
* the background of the sky:  making the **color** changes with the **bird's movement**
* the image of obstacles : use the **lightening** to present the obstacles ⚡️⚡️

To be honest, when I look back at my midterm project, I cannot believe that I made such a huge different project. This result really encourages me to try more in the future.
I feel so happy at the final I clearly learned how to use **ArrayList** to remove and add particles, which used to be a hard task for me to understand throughly. 

### Midterm Animation
![](images/wyu_images/midtermproject.png)
### First Final Project Sketch
![](images/wyu_images/firstsketch.png)
### Continuous Changing
![](images/wyu_images/addobstacles.png)
### Final Demo
![](images/wyu_images/demo1.png)

From above pictures, it is clear that my project really get a huge progress. Much better than I used to think about my final project. Just add more game functions and use the sense of movement, and the same idea can be such different.

What is more, jus using the change of color can make so much imagination and fantastic effects, which really encourages me to try to build more projects.

Thanks to my final project, with using almost all the functions in processing, now I can certainly say that I have a good commend of basic knowledge of processing.

## Friday May, 3rd
After adding the obstacles to my final project, I really feel it more like a game. And I need to set the control button of the game logic.
It looks harder than I thought before.

### Imagination

Start Setting 1<br>
![](images/wyu_images/start\ 1.jpg)

This one is really cute, and have 4 functions to click: 

* **Play** 

* **Tutorial** 

* **LearderBoard** 

* **More Games**

It reminds me of adding **the help** or the instruction of how to play the game and the idea of game in the start page. Also I can add the button of **play music** and adjust the **sound** of it, which can bring better game experience for the player.

* Start Setting 2
 ![](images/wyu_images/start2.png)

This one is more mininism, which more like what I want in my game.I like the **front** of the title "Zombie Fighter", and I will try to change the front in my game to make it more trendy 😊
This start page also have 4 funtions:

* **START** 

* **OPTION** 

* **HELP** 

* **MUSIC**

And those functions are played in the center of the page, which makes the player feel good of using it. I noticed the function of the **sound**, it looks like that you can **turn on** or **turn off** the music with the click of the button. This idea is really clever, and the logic is simple. I can use the `if` to control the move of the blue light of the botton. Like this:

```
boolean bottonisclicked = false;
if (bottonisclicked){
       fill(0,200,0) //fill green in the botton
}
```

### Reality

 ![](images/wyu_images/start3.png)
 
This is reality, still simple😢

The change of botton is not easy for me, I still need more time to default it. However, what I have done is that using the functions of `mouseRealsed` and`mousePressed` I successfully made the **moving botton**. When I pressed the botton, it will looks like a botton is **pressed down**.

## Friday April, 26th
Today, I started to build my background. To my surprise, building the background of the game more difficult than I used to think.
I would like use the perlin noise to build the terrain. However, the functions of using `noise()`and `push()` are difficult for me to understand. 

I appreciated some code from openprocessing, but most of them are made by p5.js. And try to transfer the code from p5.js to processing are more complicated than I tried before.

### For example

* `push()`problem

	![](images/wyu_images/code1.png)

	I find the code like this`push({variable,variable});` but it just bothers me that how could `push()` to have variables in the parentheses`()` with the use of brackets`{}`? It hard to understand the syntax of it. And I looked through the reference of p5.js and processing. Neither of the reference shows this kind of usage. But, it is interesting when I found this function worked out in p5.js rather than in processing. 
	
	Apart from it, I also have no idea about the use of `x:-w/2`, the only meaning I know of this form is about the range, like count from the first x to a specfic range. But in this code, it did not make sense.
	
	Need to find some help.

* `vertex()`


 It is my first time to use the `vertex`, which reminds me of using `popMatrix()`, and I really spent a lot of time in understanding it. And I tried it to build a cute terrain in my game.
 
  ```
  beginShape();
   vertex(width,height);
  vertex(0,height);
  
  for(int i=-1; i<terrain.length-1;i++){
   vertex(i*width/w,terrain[i+1]+height/2);
  }
  endShape();
  ```
  ![](images/wyu_images/terrain1.png)
  It really encourages me to continue use perlin noise to build the background!
 
 
## Wednesday April, 24th
I have analyzed my drawback of my final project today.
### Drawback
* My demo only have some simple functions of animation.

	For example, I have some functions like the bird will keep flying all the time, again and again. The bird will drop stones when I click mouse near it except when I click in the beach area. The stone will be collectived under the sea and will disappear when it touch the beach.

* The background is too simple to have the sense of movement
* The lack of game functions, still like an animation

### Challenge
Now my biggest challenge is to design the game elements.

**How to design a game which can convey the idea of the story and play more smooth?**

* The game has a start and end interface (plus background music)
* The Game start with the countdown of 60 minutes
* The bird keeps flying and accelerate its speed, the obstacles are set in random, try to use mouse to control the bird to avoid the obstacles.
* Cast stones: click on the bird to cast the stone
* Count: the count of stones at the bottom of the sea
* The requirement of win: More than 100 stones

**Examples**:
![](images/wyu_images/examples1.png)

![](images/wyu_images/examples2.png)
(Internet source)

	

## Sunday April, 21th
Today, when I continued to try the excerice in Daniel's video, it inspires me of my style of the game I want to make.

### *My exercise*

![](images/wyu_images/contour.png)

I really like it when the picture only has it contour and the contrast between white and black gives me the sense of minimalist.
It encourages me to change my game into black and white with its contour of my bird, sea and seashore.
Also, it looks like traditional Chinese painting style of Ink wash painting. Only with the change of lines it can present the movement in a really simple way.

### *The Swords*

![](images/wyu_images/jianshuo.gif)

This is a game called *The Swords* I found in Apple Store which uses the style of Ink wash painting. It really conveys my desire of using minimal style to create my game. However, the problem is how to create those kind of brush and how to make them change and appear more fluent. 

It looks like brush and may be `Class()` and `Arraylist()` can make the objects in the gif. But, how to make it move fluently? I guess I need to ask for some advice to make it.
Now, I have the protype of the game which I made in midterm, and the idea of background and style of the game. What I still need is to add movement in background and sea. 


## Firday April, 20th
My goal is to make a minimal style game, however, the problem for me now is how to make the game seems more fluent and use lines to represent the background.

For exampe

* Althrough this game looks a little *simple*, but it do use simple shapes and colors to produce the background and functions
* I mean, it gives me a *fluent experience* when I operated this game
*  And the background changes and moves with the movement of the cube, which really inspire me the *movement of background* in my game
*  In other words, I could try to make my background move with the bird in my game, which can present the feeling of movement in the game and make the game operate more fluent.
![](images/wyu_images/game.png)
[link](https://www.openprocessing.org/sketch/702172)

* This is a different work
* The elements and shapes in this game are same pixel style
* The background moves with the bird
* It has completed START and END page
* Using background song

![](images/wyu_images/flappy bird.png)


[link](https://www.openprocessing.org/sketch/701945)

I guess I still need to decide the shapes I would like to use in my game.

## Sunday April, 14th

Today I tried to combine the pixelsorting with datamoshing. But I have a problem about pixelsorting. After I appreciate the coding of Philps, it troubles me that it is hard for to change the structure from it. I mean, pixelsorting's basic method if I want to use in my project is Philp's example. So I do not know how to change this method and use the almost the same code, and I try to add more functions to it and get the totally different result. 
There is the exercise:

![](images/wyu_images/111.png)
![](images/wyu_images/milkyway.jpg)


## Friday April, 12th
Pixel sorting is so difficult for me to understand!!!! I spent a whole day in watching Daniel's video and just know the function of`set()` and `get()` . I feel so terrible about arraylist of pixels.
So I started to learn from the example from Philps. But I still get a lot of problems in finding the logic of the structure.

But I made some excises based on what I learned from videos:

![](images/wyu_images/screenshot.png)
![](images/wyu_images/1.png)

## Friday April, 5th
Today I have a more specific idea about what I want to. Instead of doing a realistic artwork, I prefer to present something more abstract with particles. To be more specific, in my previous work, I always try to make some scenario which based on reality, such as the birdstone and the button. But this time I would like to further my practice of the eat fish, which are built by bubbles to present the true fish. 

### Inspirations

* Inertia       *I really like this name :)*

![](images/wyu_images/particles.png)

[link](https://www.openprocessing.org/sketch/678253)

It inspires me of using different types of particles rather than just ellipse to present the artwork.

___

* Constellation

![](images/wyu_images/particles2.png)

[link](https://www.openprocessing.org/sketch/672320)

It inspires me of using nodes to present something like constellation. And I start to wonder whether I can use particles like rectangles to present it.

But, I still need to solve the main problem: what actually I want to present or convey? I just know what kind of form I would like to use.

:( sad about it




## Wednesday April, 3rd
Today I spend a long time in deciding my final project. To be honest, it is hard for me to find what I want to do. I would like to use particles to produce creative products, but which kind of form to present them still need time to think. I appreciated some artworks in Openprocesss, and I found nodes are really cool. The problem is that I still need to find what I want to present in my project rather than only nodes.

### Midterm Project
![](images/wyu_images/birdstone.png)

I think it can primitively work as a story-teller to tell the audience about the story of Jingwei.

## Thursday March, 28th
After having the chart with Stearns, I got some structure ideas about my project. His advice is really helpful and what's more, the code he gave me as example really provide me with specific way to build my bird and stone functions. I would like to use the game mode to present the idea of jingwei, and bcz my previous project is only presenting the bird, which is hard for others to understand it. Game structure is a good way to present a story. Thanks to Stearns' help, I feel great to continue to build my prototype of the story.


## Wednesday March, 27th
The difficult I met in my project is that I do not know how to make my stones accumulate in the bottle. I tried to watch the video of Daniel again but I did not find the solution. So I used the openprocessing. However, I still found nothing really helpful and in this process I felt very sad cuz others' products is really fancy and creative and their effects are awesome. I felt terrible about my artwork.

## Friday March, 22th
After deciding that I want to build a simulator about the story of JingWei, I start wondering how to present it.
What I want is trying to make the player to experience the story of Jingwei
### Imagination
* Use a **bottle** to present the sea

* Use the **image of bird** to present the girl called Jingwei

* Drop **stones** into the **bottle** to symbolize the action of reclamation of the sea
*
* The stone accumulated in the bottom of the bottom can present the idea of reclamation

What I want is trying to make the player to experience the story of Jingwei. So I need to add some **interaction** in the project.

* Use `mouseX` and `mouseY` to make the bird move with the **mouse** of the player

* **Click mouse** to make the bird drop the stone in to the bottle.

###Process

* Build a bottle
![](images/wyu_images/bottle.png)
Here, I use the **rectangle** and **lines** to build the body of the bottle. It reminds me of the first week when I built my house. **Small things but really need time** to find the points to make those shapes as an entity.

Also, I use `for`loop to add the line in the bottle to represent the water in a cartoon way.

```
 for (int i=0; i < 7; i=i+1) {
    line(width/2+10*i-35, height/2+80, width/2+10*i-25, height/2+90);
    line(width/2+10*i-35, height/2+80+20, width/2+10*i-25, height/2+90+20);
  } 
```
The problem is the same as the building of the bottle, I need to check out the **location** of each line to make them look more like water.

**Then**, I use build a function called `void bird()` to present the image of the bird. 

![](images/wyu_images/bird2.png)

This one is the **easiest** part, because I just need use `PImage bird` to import the image of the bird, and write`image(bird, mouseX, mouseY)` to make the bird move with the mouse.

###Challenge
Of course, in my project, the most **difficult** thing is to add the stones when I clicke the mouse and make the stones argument in the bottom.

I used to use the function and `Array` to present many balls. 

But this time , it is clear that I need to use `class` to control the drop of the stone.

I need to carefully review the video of Daniel about **the Class and Objects**, which will help me a lot in building a class.

![](images/wyu_images/video.png)

Here is the [link](https://www.youtube.com/watch?v=YcbcfkLzgvs&list=PLRqwX-V7Uu6bb7z2IJaTlzwzIg_5yvL4i).



## Wednesday March, 20th

Instead of building a real job simulator, today I thought about building a protype which also can convey the idea of simulator. I would like to build a bottle and try to use the image of crow to fill the stone into water in the bottle. It sounds like a traditional Chinese mythology called "Jingwei filling the sea". Here is some basic ideas.

**Story of Jingwei**

*"The Legend of Jingwei captures a moment of defiance in the face of impossible odds. A young girl drowns but re-emerges as Jingwei, a bird who’s determined to fill the Eastern Sea with twigs and pebbles. Despite ridicule from the sea, Jingwei stands boldly to complete her quest so others will not suffer her fate. "*

**Images of Jingwei**

![](images/wyu_images/jingwei.jpg)
*designed by William Wu*

![](images/wyu_images/jingwei2.jpg)


## Saturday March, 9th
Today, I tried to rethink about my project. Because I have found a project related to my idea. However, this project is about music visualization. 

![](images/wyu_images/inspiration.png)
![](images/wyu_images/inspiration2.png)
Here is the [link](https://www.bilibili.com/video/av32075438?from=search&seid=10815634196674367630).

In this project, the **picture** and the **donut** changes with the beat and sound of the music.

The reason why I try to think about this form to present my idea is that music visualization can also make the things change with the beat of the music. 

It looks like in job simulator, you are trying to do what in reality. However, when it comes to music visulazation, it is using the **beat** and **sound** of the music to simulator the music in the form of images.

###Another Inspiration
![](images/wyu_images/boat.png)
![](images/wyu_images/boat1.png)

Here is the [link](https://www.bilibili.com/video/av27978671?from=search&seid=5490402748513393800).

This one is also very attractive for me, cz it use the processing to make the **objects** on the picture to move, which make the images move like an animation. This form is really fascinating and I can make some **famous paints** to move, which really interested me.




## Friday March, 8th
After some days thinking, I get some ideas about my midterm project.
### Project Concept
As the result of the brainstorming in the previous lesson, my midterm project is more inclined to combine some of the logic of the theoretical course I have learned to find a job with processing, to create an interaction based technology that makes people feel the work is How to work and exist in the works of our lives. Obviously, the interactive features of processing enable people to experience this process more personally.
### Research Plan
I would like to search for some related games like job simulator and imiating the experience of working. I think appreciating these games can give me the sense of how to build my project interaction with users and it can inspire me of how to design the functions of the game.

#### Inspirations

* Job Simulator [link] (https://www.youtube.com/watch?v=3-iMlQIGH8Y)
 
![](images/wyu_images/js.png)

* Cooking Mama [link] (https://www.youtube.com/watch?v=3-iMlQIGH8Y)

![](images/wyu_images/cooking mama.png)
#### References

I would like to find some sketchs from Openprocessing to support the construction of my functions.

- Game Time [link](https://www.openprocessing.org/sketch/654476)
- Game of Life [link](https://www.openprocessing.org/sketch/667774)

However, I guess I still need find more games like those to help me finish my proposal.

## Monday March, 4th
It is a hard day for me. I have spent the whole day in changing my week3 game to this new UI game.
Because I did not use Class in week3 game, this time I try to change the Function into Class. However, it really bothers me how to use the class in ArrayList. After watching the video of Shiffman, I got the idea of how to achieve it. Still, it took me a lot of time to make the balls moving around as I used to do. After many times debugging, Because I had added the "float xx" into the move section, I could not make my balls move smoothly. I spent the whole afternoon to figure out why it did not work. But thanks god! Finally, I got it.

Here is the snapshot of the code:

![](images/wyu_images/bug1.png)


![](images/wyu_images/bug2.png)

Also, I appreciated the code of Bouncy Bubbles from the example in the processing. It really helps me to try to use the gravity. But I failed to use it in my game :(

Here is the [LINK](https://processing.org/examples/bouncybubbles.html).


But, it still hard for me to add the "scores" and " remains" function into the game. I guess I need more time to finish it and improve my game. 

## Saturday March, 2nd
Today I tried to build the UI for my week3 game(the eating ball). However, when I start thinking about the flame of it, I felt totally blank in mind. I mean, I knew I need design the start screen as well as end game screen. But I did not know how to call them when I click the button. I guess it might need the if statement, but I still had no idea about it. So I searched it in Google and I found some examples from codepen. 

Here is the [link](https://codepen.io/anon/pen/BjyzoP).

```
/********* INPUTS *********/

function mousePressed() {
  // if we are on the initial screen when clicked, start the game 
  if (gameScreen==0) { 
    startGame();
  }
  if (gameScreen==2) {
    restart();
  }
}


/********* OTHER FUNCTIONS *********/

// This method sets the necessery variables to start the game  
function startGame() {
  gameScreen=1;
}
function gameOver() {
  gameScreen=2;
}

function restart() {
  score = 0;
  health = maxHealth;
  ballX=width/4;
  ballY=height/5;
  lastAddTime = 0;
  walls = [];
  gameScreen = 1;
}

```
The **logic** of this code is really clear.

Although I am using processing to make my project, I think the logic of the **Processing** and the **Java** are the same.

It really helped me to get the idea of how to break the UI design into draw block, game contents and input sections. And I can use if statements to connect those blocks together to become my UI.


## Saturday February, 23th
Today, I tried to build my draw machine. The photo I chose is a picture from Van Gogh.

![](images/wyu_images/van1.jpg)

It is very difficult for me to start. And I tried to broke the whole process into 6 parts. The first one is setup part which contains the location and the size of the image I imported. And the second one is the draw part. I used a if statement and a for loop in it, which are my major operating mechanism. 

Then I made a brush function which can be the texture of the final paint. But this part is the most difficult one, I use the push/popMatrix,translate and rotate function to build a lot of rectangles, which can be the unit of the picture. However, it troubles me when I try to figure out the color, I still need to search some function I do not know before.

## Firday February, 22nd
Today, I explored the **OpenProcessing** for finding my inspiration.
 
[Link](https://www.openprocessing.org/)

It is a really wonderful website that I regret finding it so late.
When I appreciated the others' **brushes and games**, I felt a little sad,
cz I don't know when I can be one of the author to upload my artwork to it. It just seems like an unachieveable target.
However, I decide to appreciate others' work more than before. I think it is a suitable way for me to explore others' codes and try to practice them and write my own codes. Hope tomorrow I can be more positive hhh.

Here are some examples for my inspiration.

![](images/wyu_images/brush1.png)
[Link](https://www.openprocessing.org/sketch/427313)
![](images/wyu_images/brush2.png)
[Link](https://www.openprocessing.org/sketch/517166)




## Sunday February, 17th

On this Sunday afternoon, I have watched the video of processing of Daniel Shiffman. He is so cool! And I really like the music when I came to his homepage. Thanks to his video, I got some ideas that I ignored in the class, such as bouncing ball. It is really a good way for me to check my knowledge about processing. Hope I can finish watching section 7 in this weekend.

## Monday February, 16th

Today, I am trying to recode my game. It is still difficult for me to solve the problem of letting the rectangle back to the origin point. I think I need to read the book again and try to ask the professor my problem. But it is hard for me to ask questions :(
However, trying to use functions in code is really convinent! I think my code now is more simple and neat!I really love it!

And here is my first game
![](images/wyu_images/ball1.png)
![](images/wyu_images/ball2.png)

### Process

I made the two balls to move from different direction and **collide** with each other. Then the balls **change** the direction to the wall and back to collision.
And I add an **interaction** in this game using `keyPressed` to change the background color.

### Challenges

The challenge I met in this game is to make the two balls to collide with each other and change their direction.
I use `if` statement to control the collision and change the direction

```
//first round shape
  circleColor = circleColor + 1;
  stroke(100);
  fill(circleColor);
  ellipse( circleX, 50, 50, 50); 


  // the motion object1
  circleX = circleX + speedX;

  //if statement
  if (circleX > (width/2-25)) {
    speedX=-5;
  } 
  if (circleX < 0) {
    speedX= 5;
  }
```
the **change** of the **value** of the variable`speedX` help the circle to move and **change direction**.

But, in this process, I do not use the **distance** bewteen the two balls to change the direction and the collision, and next time I will try to use it instead of using math to calulate the distance between two balls.

## Friday February, 13th
###About Me
I am a person who wants to try a variety of things and pursue a sense of freshness. I learned some things about film editing while I was undergraduate, but I still don’t know much about creative practice. I am currently interested in these areas of big data and interaction design. I feel that it is a very cool thing to create a work in a field that I have not tried through my own learning from scratch, especially in the field of big data visualization. Currently, my favorite project is Histography, which is an interactive timeline spanning 14 billion years of history, from the Big Bang to 2017. 

Here is the [LINK](http://histography.io).

## Wednesday February, 11th

### My Inspiration

To be honest, my inspiration is from a friend of mine. My friend's major is interactive design. I often see the projects and works he has created on Facebook and I find it very interesting. Since I have been learning more about traditional news reports and theoretical knowledge, I am curious about the unlearned design and interactive design fields. In addition, I used to be an intern at Uber during my undergraduate degree. I really like the company's design philosophy. It is minimalist and close to life and is committed to connecting the city and people. This also makes me have more expectations for learning creative coding.

## Friday February, 8th

Today, I tried to create the first week homework, a house.
To be honest, when I first saw the project, my imagination is 

![](images/wyu_images/house1.jpg)
![](images/wyu_images/house2.jpg)

However, when I start to write the **code**, I find it really difficult to write by **imaganation**. I just didn't know where to start....
So I tried to paint a sketch on my paper.
Here it is
![](images/wyu_images/house3.jpg)

Although this house is very simple, I think I can use some basic knowledge of processing to finish it.

### IN PROCESS

I use rectangles and triangles to build the house, it was harder than I thought before, cz I need to calculate the **width** and the **height** of the rectangle and triangle. Also I need to remeber those points to combine those shapes into a entity....

It really spent me a lot of time to find the point of those shapes. And I miss the time using Photoshop or any other software to draw a house! I started to wonder why people use processing or codes to create artwork.. unconvienent!

Here is my house, it is really cute!
![](images/wyu_images/house5.png)

**Then** 
I tried to add some landscape on it, but I have no idea how to make the **clouds**. Because most shapes of the clouds are **curves**? I do not know how to make it. 

After consideration, I decide to add a moving sun to show the landscape.

The challenge for me is to make the sun move and make it shine in different colors.

So, I sets two variables `float x` and `float y`, which can help the sun to move.

After watching the videos of Daniel, I found it will be nice for me to make the value of sun to accument to make it move.

```
 void draw(){
  x=x+1;
  y=y-0.5;
  ellipse(100+x,100+y,90,90);
  }
```
**The challenge** in writing those codes is that I want to make the sun move in a curve line which can show the movement of the sun.

After trying several times, I found I can make *the `y` to subtract some value*, while *the `x` keeps adding value*, then the sun will move like a curve line.

### RESULT

![](images/wyu_images/house6.png)
Looks great! My first processing project is cute.



## Wednesday February, 6th
Today is my first day to use the Java and the processing.Because I used to learn a little of Python, so I made some comparation between the Python and the Processing.
###Environment
**Python** needs to download some environment to write the code, like Pycharm or Sublime Text, also you can use the **Terminal** on the computer to write and run the code.

![](images/wyu_images/python1.png)
![](images/wyu_images/python2.png)

However, using the **Processing** just need to download this software, and you can run the code on it. Also, it is convinence for the user to export as program that can run on **self-application**.

![](images/wyu_images/processing.png)

###Syntax
The syntax of those two are really different.

* The set up of **Processing** 

```
float a;
float b;
void setup(){
...
}
void draw(){
....
}
```

* The set up of **Python** 

```
name = input("Enter Your Name: ")
print("Hello " +name+ "!")
```
The difference is really obvious. In **Processing** you need to declare the variable and use `void`, `setup()` and `draw()` functions to write your code. 

However, In **Python**, what you need is just to write the variables and give them values.

To be honest, when I first wrote codes in Processing, I feel really uncomfortable to write codes with so many regulations.

I guess I still need more time to get familiar with the Processing.


