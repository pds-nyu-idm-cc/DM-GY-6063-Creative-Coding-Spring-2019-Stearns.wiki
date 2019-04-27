# Final Project Progress - 1

As the goal has been set in the last journal, I am starting the first step at this week. Rather than building the programme at the processing, I am using p5.js to do the final. As 3D blocks are more tangible and programmed in p5.js.

The first progress I made is to make 3d webGL version rotating objects on the screen. I am thinking to make a block class for 3D objects and put them togehter.

![](images/tzhang_images/final_01.gif)


# Final Project 
For the final project, I'll summerise the main point based on my pitch tonight. 

1. I am going to make a game - 3D teris game. 
2. What do I need to make it? 

   a) How to produce 3D block in processing?
   
   b) How to produce block shadow?
   
   c) How to make 3D block move smooth like in 2D version?

Overall, it is to make 3D objects in processing. 
![](images/tzhang_images/3dgame.png)


# Image Manipulation
For this week's assignment, more exercises are on how to control the image and manipulate it. It is not the core skill when I make programme in the processing, but it is thing that we want most when we need it. I was always struggled in resizing the image for the game and not be able to get the point in the most quick way, now with this assignment, I would be able to do it. 


# Midterm Progress - Final Outcome
![](images/tzhang_images/outcome.gif)

# Midterm Progress - Challenges_2
Now I am facing a challenge, that I want the shapes to be made randomly. What I meant is to let the nodes to form the shapes according to the distances. For example, if the distances of four nodes are less than 30, then the shapes are formed to be rectutangle, of the distances are less than 20, the then shapes are formed to be triangle. In this way, there will be multiply shapes on the screen randomly moving towards to the mouse positon. 

However, the it is not a good way to do so, the final outcome is that all the shapes (triangles, and rectuangles) are combined together with no reason. I am trying to do it with colors to classify the shapes. 

# Midterm Progress - Challenges_1
1. I was stuck on the iteration for the nodes to come out the form the shapes, and I know the for loop was going to work. Nor stuck for a long time, but was thinking about how to order the presence of first, second, third nodes to display. 
2.
2. mouse move action was not finished quite well at the first time. I used simple static math functions to make the nodes to move randomly. Now I use PVector to make sure the shapes is following the mouse position. The nodes are still move randomly. 

# Midterm Progress - Research & Thoughts

1. The initial idea is coming from openprocessing, the nodes are mostly used in other projects. I want to make such art projects that nodes and paticles can always move towards the mouse, and the moving actions can be quite smooth.
2. This final outcome is quite like the gif image I have shown before. But it would be random moving actions.  
![](images/tzhang_images/soundwave.gif)
3. The context of this project is mainly coming from the aesthcial and theorical perspectives. Not many cultural elements into this project. Such as how to make nodes moving on the screens, and colorfully. How to form aesthcial beautiful shapes. When I want the shapes to move towards mouse, how to make the process smooth and reasonable. From the perspective of aesthical, the choices of color is what makes the visual feeling comfortable. From the perspective of technical, I could forseen that arraylise, class, objects creation, PVectors, variables, function, and for loop interation to fulfil the interaction purpose at the end. 


# Midterm Progress - Random Shape

This journal is mainly to clarify the main point and the goal I wanna to achieve over this project. 

1. Goal: I want to make a art project, in which random shapes are formed by nodes(particles), and eventually, they move towards the position of mouse.

2. The nodes objects are intended to form in a class and store them into the arraylist so that the interation can be done to begin shapes.

3. The shapes are intended to be made from nodes by using vertex, which is originally from nodes. Theorically, two nodes can form a line, three nodes can form a triangle, and four nodes can form a rectutangle. 

4. In order to make the shapes to move towards mouse, PVector is mostly utilised to fulfil the purpose. Accerlation, gravity, veloctiy are quite important. 

# Midterm Proposal - 1 Game

For the game option, I was thinking to doing something interesting.  I am still gonna re-demonstrate the game from current market. Not sure about which one right now. But it would definitely attractive.


# Midterm Proposal - 2 Art Piece
As for this option, i was thinking about drawing a 3D piece of art work from p5 and processing. Then I realised that why can not I make it more interesting. I decided to imply pepper’s ghost for the hardware, and I am gonna projecting the art piece from terminal to the pepper’s ghost. The art piece should be highly interactive and exciting.  On the other hand, I am thinking about combing the sound and coding together, thus, the art piece should be able to reflect the wave of sound. As in gif. These are just some ideas on the sketch. Need more shaping. 

![](images/tzhang_images/soundwave.gif)

# Midterm Proposal - 3 App

I was thinking about making an app from sketch to the final product. The reason I was attracted to this idea is  because of my thesis project, where I was going to make an app for. So the basic idea of my app is to increase the travelling experience for everyone by make a personal travelling tips, simply speaking. And my plan is to finish a first part for the midterm and most of it for the final project. And then I could take it to further improvement next semester. The app I was going to make is a long taking-away, it involves lots of details to be followed and establishment. So It is kind of “cheating” that I take advantage of two classes to finish my thesis project. Well, I think i’ll go with the game option for the midterm project. 

Overall, these are just some very basic ideas from top of my head and some initial researches. I would update the final idea with more details. 

# Week_5 Journal 02

After reviewing the assignments, I spotted some errors ad improvments. There is something interesting about making a game is that sometimes you played it without any errors, and everything is all under your expectation, sometimes you just cannot get it right. So the following improvements, are the results that I played the game at least 10 times. Unsure it would be more or not, but I shall need help to fix those parts. I will update this journal.

Several future improvments: 

1. restart function not yet finished. So when the game lost, not smooth to restart the game right from the beginning.
2. I did not implement score system. 
3. Game over stage not yet done.

# Week_5 Journal 01

For this week's assigment, we were tasked to make buttons a game or a piece of art work. So actually, there are lots of choices around us. Many games can be transformed to use button control rather than using arrow keyboard control. So I was trying to mimic the Flappy Bird game as other people did before. The coding was not that hard to understand, as long as you can utilise PVector, PImage, eveything is straightforward. The only thing is for me, I not a speed coding person, so I did everything slowly. That might be the reason that I am not always good at time limit coding challenge. From my saveframe screenshot, you might find out that most of my game is almost similar to the original game. Also, in order to check the boxes of this assignment, I get rid of the arrow-key control, and switch to button control. The button UI is right on the game board. The following pics are programme screenshot.

Starting the game
![](images/tzhang_images/pic1.tif)

Game on Processing
![](images/tzhang_images/pic2.tif)

# Week_4 Journal

At very first, I was not be able to understand the drawing machine very well. Just cannot get the point of what I should do. So what I have done was to start to create grids with random colours and input the feedback into the grids to shift the cells into different shapes. The biggest challenge here for me is how to start the project. It just took me hours and think about it, and I kind of hope that the homework could be more specific about what to make. And I always has the wrong senses about when I need an object and methods. Sometimes, it just seems too redundant and not in the right place to use. I am going to work on this part for the future assignment. 

# Week_3 Journal 02
A question we designers might ask ourselves is “What skills do you think that a designer should have to be called not only as a designer, but also an artist.” People might consider qualities like being able to assign personal values, being able to be creative and facilitative to the current situation. The one other skill that tends to be forgot by most of users is being able to program or code. One might ask, why should an artist know how to code? 

Creative coding can be advantageous while trying to communicate an idea and make your message resonate with your viewer. Programming is not just invented for computer scientists, and coding is not just letters and binary. It can be visualized and well-implemented to fulfill a designers mission in many ways. Nowadays, many artworks are created digitally, with no other tools than code.

# Week_3 Journal 01

This week was an exciting week. I got the idea of how to make a basic game with relatively simple shapes. The game is to move snake to eat the food. As you go further, the snake is going to be longer and score goes higher. There is two way that the snake could be dead, which is to lose the game. You can either let the snake to hit the wall or hit itself. I was excited because it took me several days to figure out the right techniques to control the snake. Well, have to admit that there are some places that still need addressing. And the UI should be beautiful, rather than just a huge blank background. For the next few weeks, I am going to work on my art skills more. Just wait and see.

# Week_2 Journal 02
For this week's journal, I wouldl like to introduce Zach Liberman, the artisit I like most.

At the forefront of this new wave of art is Zachary Lieberman. The digital prototypes made by Zachary are not static, but dynamic. He utilised technology in a creative way to show his products. His work uses technology in a playful way to break down the fragile boundary between the visible and the invisible.

Zachary Lieberman is a new media artist and computer programmer in the United States, with a simple goal that is to make users surprised and delighted when they interact with his works. Lieberman's digital sketches have appeared in numerous exhibitions around the world, including Ars Electronica, Futuresonic, CeBIT, and the Off Festival. Augmenting the body’s ability to communicate has always been at the core of Lieberman’s work. With Theo Watson and Arturo Castro, he created openFrameworks, an open source C++ library for creative coding and graphics. 

Over all, his work uses technology in a playful way to break down the fragile boundary between the visible and the invisible. And his art work focuses around computer graphics, human-computer interaction, and computer vision. Lieberman has held residencies at Ars Electronica Futurelab, Eyebeam, Dance Theater Workshop, and the Hangar Center for the Arts in Barcelona. Most recently, he helped create visuals for the facade of the new Ars Electronica Museum, wrote software for an augmented reality magic trick, and helped develop an open source eye tracker to help a paralyzed graffiti artist draw again. In some way, Zachary Lieberman is the starter of the program Integrated Digital Media at NYU.

![](images/tzhang_images/zach.png)


# Week_2 Journal 01

Program is always magical to me, even if I was from computer science background. I have been touch with multiple programming languages, and used them to fulfil several purposes, such as speech processing, natural language processing. For most of the time, I was the person behind the scene to make a program and assure the function outside looks fancy. I just don’t know why the coding can be such creative and every time I saw an art piece or a well-designed product, I want to explore the program behind them, I want to tear the art apart, and figure out what is running to make it so attractive. So I would say, use programming to make art is something I have heard of but I might never want to try before. In some way, it challenges my coding skills. Seems like I am growing up, and learn something new.

# Week_1 Journal 02
This journal is a little bit delayed......
So I thought it might be a good chance for me to review the old projects and assignments I have done and gain some inspirations from them. So week one is basic, and at that point, I still dont know how to use code to draw, even though I am from computer science background. It is so strange to draw lines by programming. I still remembered it is so difficult and waster of time for me to put a background image on the processing. I just realised that I need to rezise it with pixel rather than inches or cetimeters. Good thing is that I have got the knowledge to do that. Just to mention that PVector is a magical thing to manipulate the shapes, wondering how I could apply that to 3D objects. 

# Week_1 Journal 01

I am Tao ZHANG, just a newbie accidentally stepping into the world of UI & UX, Interaction design and physical computing. I am curious about all the things happening around and willing to devote my time on creating these mystical gadgets. My background is all about computer science and artificial intelligence, I never actually thought about how is the life cycle for a product, and the relationship between my software skills and interaction design. The first time I saw human computer interaction projects in MIT Media Lab, tangible interaction group, I was impressed by the way they were using  various common material and objects to tell a story, and behind all of that, is software and hardware. I never expect how computer looks like when someone put clothes on it, everything changes. Therefore, I decided to pursuit on the way of bridging the gap between technology and human. Well the first step to start is becoming a good UX designer.

