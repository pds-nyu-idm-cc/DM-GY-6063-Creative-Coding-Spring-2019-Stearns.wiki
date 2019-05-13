# Journal 27
This journal is the final journal to just to express thanks our coding instructor Phillip, for his continuous efforts on teaching us and always give us inspirations and encourages. We could never achieve this without his help. Have a great summer!

# Tuesday May 7th
# Journal 26
Final demonstration.
![](images/tzhang_images/final.gif)
The gif demonstrate the final outcome. Several points are I should go further.

1. I did not kill the particles on the screen, which cause overlapping. Kill function did not fully finish.
2. No color change for the particles.
3. Music added to fit with the text background.
4. All the particle movements seem random but in a order to get back.

# Journal 25
Final Update - particle movements (velocity and accerleration) and mouse hovering. I started to looked in to mouse hover to change the particle movements. For partivle movements, I first create velocity PVector and apply it to position, then create accerleration PVector and apply it to position, all basic ideas and code to fulfil. 

		 PVector target_vel = new PVector(target.x, target.y);
    target_vel.sub(pos);
    target_vel.normalize();
    target_vel.mult(particlespeed*proximity);
    
	   vel.add(acc);
	  	pos.add(vel);
	   acc.mult(0);
   </code> 
   For the mouse hovering, is to think mouse as a huge circle and define its distance first, then substract the current positon for velocity and accerleration change. 

		float mouseDist = dist(pos.x, pos.y, mouseX, mouseY);
    float mouseMove = 250;
  
	  if(mouseDist < mouseMove){
	    PVector movePush = new PVector(pos.x, pos.y);
	    movePush.sub(new PVector(mouseX, mouseY));
	    movePush.normalize();
	    movePush.mult((mouseMove-mouseDist)*0.003);
	    acc.add(movePush);
	  }
  


# Tuesday Apr 23th
# Journal 24
Final update 01: I am first start to make the particle calss. As my previous journals have stated many times about using the particle system, and how to fulfil it. It is not a difficule job rightn now. I just need to figure out what my particle goal is. Still need time, but not consuming. 

		class Particle { // initialise the new object
	  float particledistance = 50;
	  float particlespeed = 4.0;
	  float particleforce = 0.1;
	  float particleSize = random(3, 8);
	  
	  PVector pos = new PVector(0, 0);
	  PVector vel = new PVector(0, 0);
	  PVector acc = new PVector(0, 0);
	  PVector target = new PVector(0, 0);
  
	   void particle_display() { // display particles 
	      noStroke();
	      fill(255,0,64);
	      ellipse(pos.x, pos.y, particleSize, particleSize);
	  }</code>


What I have done here is not yet finished, I only defined the PVectors and compare the distances, I did not add the velocity and force to the particles. Then I put up a basic display functions. Briefly, it is all I got now.

# Journal 23 - Final Proposal
I had two ideas for my final project. The first one is to create a 3D game which involve lots of cubes and webcam mechanisms. And I summerise the points as following:

a) How to produce 3D block in processing?

b) How to produce block shadow?

c) How to make 3D block move smooth like in 2D version?
![](images/tzhang_images/3dgame.png)

However, after a carefuly consideration, and lots of failed tries on this 3D game, I pivoted and changed my topic and back to particle system again. I started to think what could particles do, the following is the most typical outcome that could be achieved by particle systems.

![](images/tzhang_images/particle2.png)
![](images/tzhang_images/particle1.png)

I start to think what if I could make some particles and do the similar things, let particles to form images or words to express the meanings. The idea is straightforward and easy to understand. So I list several points I need to achieve during this process.

a) I need to produce a particle class, with function that could make particles move and display.

b) random generation for particles.

c) Use PGraphics (introduced before) to draw either images or texts.

d) Add a mouse hovering function on the particles.



# Tuesday Apr 16th
# Journal 22

For this week's assignment, more exercises are on how to control the image and manipulate it. It is not the core skill when I make programme in the processing, but it is thing that we want most when we need it. I was always struggled in resizing the image for the game and not be able to get the point in the most quick way, now with this assignment, I would be able to do it. 

# Journal 21 - Research Presentation

# Martin Wattenberg

From my conclusion, Martin Wattenberg is a AI researcher, data visualiser, artist. And involving with machine learning, journalism and Google "Big Picture" HCI research. Martin M. Wattenberg is an American scientist and artist known for his work with data visualization. He co-leads the People and AI Research initiative at Google. 

One of his project call THINK MACHINE:
The think machine can display the thinking step of a computer playing the chess against the people. 

![](images/tzhang_images/THINKMACHINE.PNG)

Other is WIND MAP: The wind map grabs the data online and generates the real-time wind visualisation the specific map location.

![](images/tzhang_images/WINDMAP.PNG)

(Reference: http://www.bewitched.com/)

# clickclickclick.click

Clickclickclick.click reveals the browser events used to monitor our online behaviour. Big data and online profiling are a shared field of interest of the VPRO Medialab and Moniker. Clickclickclick.click was made in conjunction with We Are Data, a travelling installation. 

Lots of people on internet was actually afraid of this thing, and thinking that it might be able to steal their bank card information. The truth is that any browser is monitoring your activity everyday. We should be afraid of all, but we are all have a food heart to be a responsible men, especially for those big company. This website just reveal something we never know or never want to know before.

![](images/tzhang_images/CLICK.PNG)

# Nonotak

Noemi Schipfer + Takami Nakamoto =  Nonotak, founded by these two people. Nonotak, also known as Nonotak Studio, is a collaborative installation and performance project founded by visual artist Noemi Schipfer and architect-musician Takami Nakamoto that was conceived in 2011 with a commission from architect Bigoni-Mortemard to create a mural in the lobby of a public housing building in Paris.

![](images/tzhang_images/NONOTAK.PNG)

# Tuesday, Apr 9th
# Journal 20
Midterm Self Reflection - Final Outcome

![](images/tzhang_images/outcome.gif)

Somethings we could found out from the midterm project:

1. Particles are interesting things to control and manipulate. The class to create particle objects are usually 2 main parts. The first one is to create particel movements, which are make sure particle can be moved around.It is a little bit tricky, but not that difficult. The idea of moving the particles is first to measure the distances and then ease the particles when it approaches the target. Eventually, you'll need to apply the force and velocity to the particles. And next part is to make particles to display around. It is simple, you only need to decide, what kinds of shapes, you would like particles to be.

2. As for the main file, the first thing to consider is always to make arraylist for particles. You'll need to iterate the particles into the list, and then based on whatevert condition you have to display them again.

# Journal 19

Midterm Progress - Challenges_2

Now I am facing a challenge, that I want the shapes to be made randomly. What I meant is to let the nodes to form the shapes according to the distances. For example, if the distances of four nodes are less than 30, then the shapes are formed to be rectutangle, of the distances are less than 20, the then shapes are formed to be triangle. In this way, there will be multiply shapes on the screen randomly moving towards to the mouse positon. 

However, the it is not a good way to do so, the final outcome is that all the shapes (triangles, and rectuangles) are combined together with no reason. I am trying to do it with colors to classify the shapes. 

![](images/tzhang_images/outcome.gif)

I am gonna experiment and try other solutions more.

# Tuesday Apr 2nd
# Journal 18
Midterm Progress - Challenges_1

1. I was stuck on the iteration for the nodes to come out the form the shapes, and I know the for loop was going to work. Nor stuck for a long time, but was thinking about how to order the presence of first, second, third nodes to display. 

2. mouse move action was not finished quite well at the first time. I used simple static math functions to make the nodes to move randomly. Now I use PVector to make sure the shapes is following the mouse position. The nodes are still move randomly. 


# Journal 17
"I am wo with nature" - Woody Allen
This week is still growing for different coding skills. Now I am aiming to perlin noise walk, which from my understandin is a different kind of random walk. What a random walk is a path defined as a series of random steps. On the other hand, the definition of "perlin noise" is about "A good random number generator produces numbers that have no relationship and show no discernible pattern. As we are beginning to see, a little bit of randomness can be a good thing when programming organic, lifelike behaviors." An algorithm known as “Perlin noise,” named for its inventor Ken Perlin, takes this concept into account.

The very much important thing about perlin noise is that it produces natural and smooth order, rathan than pure random generations.

	class Walker {
	  float x,y;
	 
	  float tx,ty;
	 
	  Walker() {
	    tx = 0;
	    ty = 10000;
	  }
	 
	  void step() {
	x- and y-location mapped from noise
	    x = map(noise(tx), 0, 1, 0, width);
	    y = map(noise(ty), 0, 1, 0, height);
	 
	Move forward through “time.”
	    tx += 0.01;
	    ty += 0.01;
	  }
	}
</code>

(Reference: https://natureofcode.com/book/introduction/)

# Tuesday Mar 26th
# Journal 16
From this week, the journal is going for a learning process, while on the midterm period. So this week is for rendering techniques. 

Let's start, from my understanding is that, rendering = drawing. Because ,render is to make things more beautiful and display it on the screen or off the screen at that moment. At this point, I still do not know there is a thing called renderer for drawing.

Rendering from the definition, "All of the drawing features available in the display window can be applied to an offscreen drawing surface and then drawn back into the display window as an image or texture. This technique makes it easier to imagine a program as a stack of layers similar to the technique used in photo editing and vector drawing software."

The first example I looked into the cube rendering with PGraphics. Well, the first thing that surprised that the cube can be made from "cube", rathen than using PVector for x, y, z. emmmm...., I was, nobody telling me that it is a more easy way. Good thing I found it now. Then, looking through the code to know that P3D is the renderer for 3D dimension to display on the screen, as well as the P2D for 2D objects. 

	PGraphics cube;
	
	void setup() {
	  size(100, 100, P3D);
	  cube = createGraphics(width, height, P3D);
	}
	
	void draw() {
	  background(0); 
	  drawCube();
	  image(cube, 0, 0);
	}
	
	void drawCube() { 
	  cube.beginDraw();
	  cube.lights();
	  cube.background(0);
	  cube.noStroke();
	  cube.translate(width/2, height/2);
	  cube.rotateX(frameCount/100.0);
	  cube.rotateY(frameCount/200.0);
	  cube.box(40);
	  cube.endDraw();
	}
</code>


(Reference: https://processing.org/tutorials/rendering/)



# Journal 15
Today, I was looking into the processing - PGaphics. Normally, we use this class if you need to draw into an off-screen graphics buffer. A PGraphics object can be constructed with the createGraphics() function. And in order to get more deep into this PGraphics, I watched a video on channel - funprogramming. And the following example code is something I have tried to learn the PGraphics.

	PGraphics letters;
	PGraphics squares;
	
	void setup() {
	  	size(500, 500);
	  
	  	letters = createGraphics(width, height);
	  	squares = createGraphics(width, height);
		}
		void draw() {
	  	background(0);
    
	  letters.beginDraw();
	  letters.text(int(random(10)), 
	  random(width), 	
	  random(height));
	  letters.endDraw();
	  
	  squares.beginDraw();
	  squares.fill(#000044);
	  squares.rect(random(width), 
	  random((height), 40, 40);
	  squares.endDraw();
  
	  image(letters, 0, 0);
	  image(squares, 0, 0);
	}
</code>



# Tuesday Mar 19th
# Journal 14
Midterm Progress - Research & Thoughts

1. The initial idea is coming from openprocessing, the nodes are mostly used in other projects. I want to make such art projects that nodes and paticles can always move towards the mouse, and the moving actions can be quite smooth.

2. This final outcome is quite like the gif image I have shown before. But it would be random moving actions.  
![](images/tzhang_images/soundwave.gif)

3. The context of this project is mainly coming from the aesthcial and theorical perspectives. Not many cultural elements into this project. Such as how to make nodes moving on the screens, and colorfully. How to form aesthcial beautiful shapes. When I want the shapes to move towards mouse, how to make the process smooth and reasonable. From the perspective of aesthical, the choices of color is what makes the visual feeling comfortable. From the perspective of technical, I could forseen that arraylise, class, objects creation, PVectors, variables, function, and for loop interation to fulfil the interaction purpose at the end. 

# Journal 13
Midterm Progress - Random Shape

This journal is mainly to clarify the main point and the goal I wanna to achieve over this project. 

1. Goal: I want to make a art project, in which random shapes are formed by nodes(particles), and eventually, they move towards the position of mouse.

2. The nodes objects are intended to form in a class and store them into the arraylist so that the interation can be done to begin shapes.

3. The shapes are intended to be made from nodes by using vertex, which is originally from nodes. Theorically, two nodes can form a line, three nodes can form a triangle, and four nodes can form a rectutangle. 

4. In order to make the shapes to move towards mouse, PVector is mostly utilised to fulfil the purpose. Accerlation, gravity, veloctiy are quite important. 

# Tuesday, Mar 12th
# Journal 12

Midterm Proposal - 1 Game: For the game option, I was thinking to doing something interesting.  I am still gonna re-demonstrate the game from current market. Not sure about which one right now. But it would definitely attractive.

Midterm Proposal - 2 Art Piece: As for this option, i was thinking about drawing a 3D piece of art work from p5 and processing. Then I realised that why can not I make it more interesting. I decided to imply pepper’s ghost for the hardware, and I am gonna projecting the art piece from terminal to the pepper’s ghost. The art piece should be highly interactive and exciting.  On the other hand, I am thinking about combing the sound and coding together, thus, the art piece should be able to reflect the wave of sound. As in gif. These are just some ideas on the sketch. Need more shaping. 

![](images/tzhang_images/soundwave.gif)

Midterm Proposal - 3 App: I was thinking about making an app from sketch to the final product. The reason I was attracted to this idea is  because of my thesis project, where I was going to make an app for. So the basic idea of my app is to increase the travelling experience for everyone by make a personal travelling tips, simply speaking. And my plan is to finish a first part for the midterm and most of it for the final project. And then I could take it to further improvement next semester. The app I was going to make is a long taking-away, it involves lots of details to be followed and establishment. So It is kind of “cheating” that I take advantage of two classes to finish my thesis project. Well, I think i’ll go with the game option for the midterm project. 

Overall, these are just some very basic ideas from top of my head and some initial researches. I would update the final idea with more details. 

# Journal 11

After reviewing the assignments, I spotted some errors ad improvments. There is something interesting about making a game is that sometimes you played it without any errors, and everything is all under your expectation, sometimes you just cannot get it right. So the following improvements, are the results that I played the game at least 10 times. Unsure it would be more or not, but I shall need help to fix those parts. I will update this journal.

Several future improvments: 

1. restart function not yet finished. So when the game lost, not smooth to restart the game right from the beginning.
2. I did not implement score system. 
3. Game over stage not yet done.


# Tuesday, Mar 5th
# Journal 10

For this week's assigment, we were tasked to make buttons a game or a piece of art work. So actually, there are lots of choices around us. Many games can be transformed to use button control rather than using arrow keyboard control. So I was trying to mimic the Flappy Bird game as other people did before. The coding was not that hard to understand, as long as you can utilise PVector, PImage, eveything is straightforward. The only thing is for me, I not a speed coding person, so I did everything slowly. That might be the reason that I am not always good at time limit coding challenge. From my saveframe screenshot, you might find out that most of my game is almost similar to the original game. Also, in order to check the boxes of this assignment, I get rid of the arrow-key control, and switch to button control. The button UI is right on the game board. The following pics are programme screenshot.

Starting the game
![](images/tzhang_images/pic1.tif)

Game on Processing
![](images/tzhang_images/pic2.tif)

# Journal 09
This week's journal is about MoMA exhibitions. Even though I am not always into the artist display, but MoMA is something that coud trigger my interests. The exhibitons in the MoMA is not all about art design, they get everything. This trip is just for me to gain more athestical knowledges. 

“Is there art in a broomstick? Yes, says Manhattan's Museum of Modern Art, if it is designed both for usefulness and good looks.” - 1953 Time magazine review of one of MoMA’s mid-century Good Design exhibitions. It let people to think that What is good design and how can it enhance everyday life?

![](images/tzhang_images/moma1.PNG)

Simone Fattal: "Works and Days explores the impact of displacement, as well as the politics of archeology and excavation, as these themes resonate across the artist’s multifaceted practice."

![](images/tzhang_images/moma2.PNG)

 

# Tuesday, February 26th
# Journal 08
This weeks's assignment is to reproduce the art work we could found online with a reasonable time range. We are asked to user arrary and class to remake the art work. From my perspective, art work and aesthical thing is not my strong part. And I chose the artisit called  Sophie Taeubar. The following image is her art work. 

![](images/tzhang_images/colorgrid.JPG)

This image is full of boxes and grid with colors filled in. And I started think how can I make various boxes over it. The best thing to do is make a arraylist of grid and make them show on the screen and rearrange them into random orders, so that it satisfy the art work's requirements, with grids and different colors. The following is the final outcomes. 

![](images/tzhang_images/picgrid.TIF)

From the coding part, what I have done is two parts. First is to make grid class and then make the grids into arryalist to demonstrate the final piece. 

1. For the grid class, the core idea is that when my mouse hovering on the screen, the grid starts to move randomly and make diffent rectangle shapes in different positions. So there is only one function to fulfil, with x, y, height, width preset for the grid. 
2. As for the main class, make the grid, draw the gird, and call the function of mouse moving from grid class to display the final outcome. The entire idea for coding is not difficult. Most of them are simple techniques from processings.


# Journal 07

At very first, I was not be able to understand the drawing machine very well. Just cannot get the point of what I should do. So what I have done was to start to create grids with random colours and input the feedback into the grids to shift the cells into different shapes. The biggest challenge here for me is how to start the project. It just took me hours and think about it, and I kind of hope that the homework could be more specific about what to make. And I always has the wrong senses about when I need an object and methods. Sometimes, it just seems too redundant and not in the right place to use. I am going to work on this part for the future assignment. 

# Tuesday, February 19th
# Journal 06
This journal is to introduce David Cool, a creative  coding artist and technologist. I describe himself as a creative beast. Rightn now, his creative work focuses more on the sound visualisation, and his previous works are more on installation and utilised processing library. His music work is very much related to his art work, majority of his music projects involved with tons of objects and shapes. It is not only just about the digital stuff, but also about physical presentation. 

On the other hand, he is a creative teacher. Seems like most of the creative artisit are fond of being a teacher, which is great! His teaching interests focus on programming, creative coding, building circuit, and digital fabrications. I like him because of his work is not limited to just on the screen, but also working on laser cutting, 3d printing and other machine projects. He alwasy try to mapping his work onto various physical objects for creative demonstrations.

![](images/tzhang_images/davidcool.png)

# Journal 05

This week was an exciting week. I got the idea of how to make a basic game with relatively simple shapes. The game is to move snake to eat the food. As you go further, the snake is going to be longer and score goes higher. There is two way that the snake could be dead, which is to lose the game. You can either let the snake to hit the wall or hit itself. I was excited because it took me several days to figure out the right techniques to control the snake. Well, have to admit that there are some places that still need addressing. And the UI should be beautiful, rather than just a huge blank background. For the next few weeks, I am going to work on my art skills more. Just wait and see.

# Tuesday, February 12th
# Journal 04
For this week's journal, I wouldl like to introduce Zach Liberman, the artisit I like most.

At the forefront of this new wave of art is Zachary Lieberman. The digital prototypes made by Zachary are not static, but dynamic. He utilised technology in a creative way to show his products. His work uses technology in a playful way to break down the fragile boundary between the visible and the invisible.

Zachary Lieberman is a new media artist and computer programmer in the United States, with a simple goal that is to make users surprised and delighted when they interact with his works. Lieberman's digital sketches have appeared in numerous exhibitions around the world, including Ars Electronica, Futuresonic, CeBIT, and the Off Festival. Augmenting the body’s ability to communicate has always been at the core of Lieberman’s work. With Theo Watson and Arturo Castro, he created openFrameworks, an open source C++ library for creative coding and graphics. 

Over all, his work uses technology in a playful way to break down the fragile boundary between the visible and the invisible. And his art work focuses around computer graphics, human-computer interaction, and computer vision. Lieberman has held residencies at Ars Electronica Futurelab, Eyebeam, Dance Theater Workshop, and the Hangar Center for the Arts in Barcelona. Most recently, he helped create visuals for the facade of the new Ars Electronica Museum, wrote software for an augmented reality magic trick, and helped develop an open source eye tracker to help a paralyzed graffiti artist draw again. In some way, Zachary Lieberman is the starter of the program Integrated Digital Media at NYU.

![](images/tzhang_images/zach.png)


# Journal 03

Program is always magical to me, even if I was from computer science background. I have been touch with multiple programming languages, and used them to fulfil several purposes, such as speech processing, natural language processing. For most of the time, I was the person behind the scene to make a program and assure the function outside looks fancy. I just don’t know why the coding can be such creative and every time I saw an art piece or a well-designed product, I want to explore the program behind them, I want to tear the art apart, and figure out what is running to make it so attractive. So I would say, use programming to make art is something I have heard of but I might never want to try before. In some way, it challenges my coding skills. Seems like I am growing up, and learn something new.


# Tuesday, February 5th
# Journal 02
This journal is a little bit delayed......
So I thought it might be a good chance for me to review the old projects and assignments I have done and gain some inspirations from them. So week one is basic, and at that point, I still dont know how to use code to draw, even though I am from computer science background. It is so strange to draw lines by programming. I still remembered it is so difficult and waster of time for me to put a background image on the processing. I just realised that I need to rezise it with pixel rather than inches or cetimeters. Good thing is that I have got the knowledge to do that. Just to mention that PVector is a magical thing to manipulate the shapes, wondering how I could apply that to 3D objects. 

# Journal 01

I am Tao ZHANG, just a newbie accidentally stepping into the world of UI & UX, Interaction design and physical computing. I am curious about all the things happening around and willing to devote my time on creating these mystical gadgets. My background is all about computer science and artificial intelligence, I never actually thought about how is the life cycle for a product, and the relationship between my software skills and interaction design. The first time I saw human computer interaction projects in MIT Media Lab, tangible interaction group, I was impressed by the way they were using  various common material and objects to tell a story, and behind all of that, is software and hardware. I never expect how computer looks like when someone put clothes on it, everything changes. Therefore, I decided to pursuit on the way of bridging the gap between technology and human. Well the first step to start is becoming a good UX designer.

