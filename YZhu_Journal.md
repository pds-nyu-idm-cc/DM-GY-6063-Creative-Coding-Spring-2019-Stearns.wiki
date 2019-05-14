# Yundi Jude Zhu's Creative Coding Journal

## Monday, May 13, 2019
### Week 14 Journal 27&28: Final notes

Here is the final documentation for my final project:

"Face Pong" is an AR Pong Game that can turn any same-color object into virtual paddels to hit the ball. 
 
 * Use the mouse to click on the object and the program will start color tracking and draw rectangles. 
 * Move your object to hit the ball to score.
 * The higher the score is, the faster the ball moves.
 * Press "s" to save a screenshot.
 * Press "r" to reset the ball's position, in case it's stuck somewhere. This function is also used to test what happens when the score reaches 100, 300, 500, 1000.

Check out the creative making process here: [http://www.juuud.com/argames](http://www.juuud.com/argames)

For this final project, I extend the computer vision I've been exploring since my midterm project--AR Spongebob Selfie Prototype.

I customized functions to make the ball move and generate smoke after collision. I also used Array and ArrayList to make multiple paddles and smoke effects. I used video as my main media for AR and computer vision. The program can also export screenshots when press the "s" button.

The meaning of this interactive program is not about getting higher scores, but to try out the AR function by turning anything into a human-computer interaction tool. I want people to make funny movements and take interesting screenshots while playing around with the ball.

I cannot believe this is the last journal. I had a great semester, and it's been an amazing start for my life-long exploration of creative coding. Thanks to professor, amazing classmates, and all the amazing artists that we learned about during the semester!

Keep on the good work!

## Tuesday, May 8, 2019
### Week 13 Journal 26: Inspiration from classmates' fial project presentation

First of all, I want to say that I am so honored to be in a group of super talented people. I saw so many great projects today, and I am super excited for the future use of our final projects.

Nicole and I want to combine our projects together. We would like to make Nicole's amazing bubbles interact with human shadows captured by computer vision. It should be possible if I imported her particle codes into my computer vision library. I know how to make the bubbles appear on video, which I did for my midterm project. The problem is how do I transfer the mousePressed() into human-shape detection.

Here are two solutions I brainstormed:
First, I can use my Face Pong strategy to detect the color of human skins and transfer into virtual bubbles. The bubbles can then generate particles that can be interactive to other bubbles.

Or, I can use the same code for pixel motion detection. The particles can be generated according to the amount of pixel changes, like more bubbles will pop up if you move your arms super fast.

Maybe these two strategies can both exist so that we have one class of bubbles for human shapes and one class for movement.

Sounds like a plan and I will work on it!


## Tuesday, May 7, 2019
### Week 13 Jouranl 25: Final Wrap Up

I have been exploring the video and computer vision in Processing and find it very interesting to engage human-computer interactions.

I work and live few blocks away from the [Coolture Impact](https://www.cooltureimpact.com/), an interactive public art platform at Port Authority Terminal. One of the interactive artwork featured recently is Stardust Wishes. It offers visitors a unique experience of this emerging art form. By moving, dancing, waving, or pointing, visitors create their own spectacular light show. Whether shooting holiday fireworks across the massive screen, effortlessly creating swirls of kaleidoscopic colors with a wave of the hand, or swaying an abstract deco cityscape of light, they are essential participants in a unique artistic experience.
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1cb3471c10b7175847e78/1557252936018/coolture+impact.gif?format=2500w)
People interact with the Coolture Impact at the Port Authority in New York City. VIDEO CREDIT: JOHN FRATASSI

Every time I walked by the art installation, I slowed down my pace and interact with the virtual elements in the screen. Even a small movement of a simple image can trigger a lot of fun. So, I really want to make something as simple and as fun.

So, my idea is very simple. I want to make an interactive program that can turn a user’s object into a virtual object to interact with the screen.

First of all, I tried motion tracking. 
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1cced983e89000138c781/1557253369417/motion+tracking+code.png?format=2500w)
Screenshot of the code for motion tracking.

The core idea for motion tracking in Processing is to go over all the pixels and look for the thing that I want to track, either it’s brightness of a color or the movement between previous pixels and current pixels.

It turns out like this:
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1ced5f9619a5283941a3a/1557253851179/MOTION+TRACKING+1.gif?format=1500w)

My movement was mapped out by white points, and the colorful ball is able to travel to where the pixels are moving most.

Then I tried simple color tracking. Colors can only be compared in terms of their red, green, and blue components, so it’s necessary to separate out these values. To compare the colors is to calculate the distance between two points via the Pythagorean Theorem, which is to think of color as a point in three-dimensional space and instead of (x,y,z) we have (r,g,b). If two colors are near each other in this color space, they are similar; if they are far, they are different.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1d1bee4966b9d725b53ec/1557254667298/color+tracking.gif?format=1500w)
Tracking my skin color and map out the bones with blue points.

Ok, now it’s time to add the virtual element to interact with. So, the first thing came to my mind was a ball. I can make an AR Pong game to pay tribute to my first try of programing.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1d5c8e2c483a9fe415aa6/1557255631299/ball.gif?format=1500w)
An automatically generated virtual ball

And not it’s time to turn my red pen into a paddle to hit the virtual ball:

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1d6454785d34716b196ce/1557255768176/first+try+of+paddle.gif?format=1500w)
The color of the red pen was tracked and turned into a virtual paddle.

Then I used ArrayList to create multiple virtual paddles:

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1d6f0e4966bcb8acca013/1557255935957/ArrayList+code.png?format=2500w)
Screenshot of the ArrayList code to create multiple rectangular paddles.

Now my two red pen are turned into multiple paddles. I also created a function to merge the squares into one when they collide each other.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1d81d6e9a7f2a0ac49211/1557256233098/multiple+paddles.gif?format=1500w)

However, I had trouble making the ball detection works. So I went to the Teaching Assistant, and he told me that to make the Pong game work, I need the ball to bounce to four directions in reaction to the four edges of the square paddle, so I divided the paddle into four parts:

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1d99971c10bcca7c2a9d2/1557256614144/Ball+detection.jpg?format=2500w)

The code looks like this:
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1da0cec212d21650850f8/1557256732325/Ball+detects+four+edges.png?format=2500w)

I also added a virtual explosion to exaggerate the ball-paddle collision.

Boom! It works! 

Check out the AR Pong Game that can turn anything you have into a virtual paddle to hit the ball:

Single mode using a red pen:
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1dc27fa0d601bff7b408e/1557257276946/AR+Pong+Game+single+pen+mode.gif?format=1500w)

Of course there is multiple player mode:
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1e304a4222fda78954e57/1557259025571/star+war.gif?format=1500w)

Now it’s time to try out turning face into a paddle:
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1e39c15fcc06e0b568110/1557259234744/single+person.gif?format=1500w)

And of course I tried to play in multiple player mode:
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1e433eb3931623976da50/1557259364637/Multiple+people.gif?format=1500w)

To add levels of difficulties, I also coded a function to speed up the ball when the score reaches 100, 300, 500, and 1000.
![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5cd1e4ab65dfcb0001ccdb71/1557259865877/single+face+doesn%27t+move.gif?format=1500w)

I am very satisfied with the result. I was able to use ArrayList to create multiple squares and explosion, Computer Vision core ideas to track motion and color, functions and conditional loops to make a simple game.

It's been an amazing semester, and I could not believe how much I learned during these few months of first try of coding. I think the most important thing I learned from this class is the logic of programing. Instead of puting everything on the table like a painting, I need to think through what elements are essential for what kind of results that I want to achieve. Then figure out the connections between them, and write out the logic for triggering that condition.

Of course what I learned and capable of doing is just the tip of an iceberg. But I am super happy with the results that I can start my creative coding journey with basic knowledge of algorithm and a few words in the language of Java and Javascript.

A big thank you to my professor and classamtes!

## Tuesday, April 30, 2019
### Week 12 Journal 24: Updates on Final Porject

So, last week, I was able to use an arraylist to create multiple squares by color tracking. Once I click on the color that I want to track, the program is able to draw squares on the similar colors sensed by the camera.

This week, I want to add more interactivity into the project, so I was trying to make an AR pong game.

Here is my doodle of the idea:
![](images/yzhu_images/3.jpg)

I was able to create a virtual ball randomly flying in the screen, detect the walls and reset itself if it's outside the screen.
![](images/yzhu_images/ball1.gif)

Then I tracked the color of my red pen to draw a square on the screen, so that I can turn my red pen into a virtual paddle.
![](images/yzhu_images/ball2.gif)

Looks not bad. But I had problem detecting the edges of the square. I know the square is:

rect (minx, miny, maxx, maxy);

But I couldn't make this code work:
  //void checkSquare(Square minx,miny,maxx,maxy) {
  //  if (y - r < miny + s.h/2 && y + r > miny - maxy/2 && x - r < minx + maxx/2) {
  //    if (x > minx) {
  //      float diff = y - (miny - maxy/2);
  //      float rad = radians(45);
  //      float angle = map(diff, 0, maxy, -rad, rad);
  //      xspeed = 5 * cos(angle);
  //      yspeed = 5 * sin(angle);
  //      x = minx + maxx/2 + r;
  //      //xspeed *= -1;
  //    }
  //  }
  //}
  
  I need help please!!!

## Monday,April 29, 2019
### Week 12 Journal 23: Notes on computer vision

Here is my study notes on computer vision.

I watched Daniel Shiffman's tutorial video:
[11.4: Introduction to Computer Vision - Processing Tutorial](https://www.youtube.com/watch?v=h8tk0hmWB44&list=PLRqwX-V7Uu6aG2RJHErXKSWFDXU4qo_ro)

Core idea: 
To track color means to find the distance between two pixels’ RGB differences. Think of the color as a 3D space. 

R G B
0,100,255
200,50,255

Float diff = dist (r1, g1, b1, r2, g2, b2);

To keep track at a specific pixel, look at the currentColor,and set initial x,y to (0,0).

No need to display the video when using computer vision, camera is just a sensor.

To track motion: compare each frame’s pixel changing.

OpenCV: originally invented by Intel. Now maintained by Open Processing.

Face Detection: try to detect how many faces, swap faces.

Microsoft kinect sensor: Open an Eye? 3D depth. Open Kinect is for Mac. Simple OpenanEye. Look for Kinect version 2.

[11.5: Computer Vision: Color Tracking - Processing Tutorial](https://www.youtube.com/watch?v=nCVZHROb_dE&list=PLRqwX-V7Uu6aG2RJHErXKSWFDXU4qo_ro&index=2)

Here is an article that I found very helpful:
[Computer Vision for Artists and Designers: Pedagogic Tools and Techniques for Novice Programmers](http://www.flong.com/texts/essays/essay_cvad/)

Computer vision is to let computer to see. To find something by what it sees.

Begin loop to walk through every pixel: (the most important code for going through pixels)
For (int x = 0; x < video.width; x++ ) {
……

Use the distance formula to find out if this pixel is the most “red” pixel, if we are tracking red.

Set the averageX and averageY to 0.
Int count = 0 to look at how many pixels are red.

If (d < threshold) {
	aveX += x;
	avgY += y;
	Count++;

Add up all the x and y to take the average.

If (count > 0) {
	avgX = avgX / count;
	avgY = avgY / count;
	Fill…

Threshold is used to better track the color. It looks more stable.

## Tuesday, April 23, 2019
### Week 11 Journal 22: Final project update: Color Tracking

I have been watching Daniel’s tutorial on Computer Vision and played around with the [Blob Detection](https://www.youtube.com/watch?v=h8tk0hmWB44&list=PLRqwX-V7Uu6bw0bVn4M63p8TMJf3OhGy8&index=5&t=0s) example. 

It’s built on pixel [motion detection and color tracking](https://www.youtube.com/watch?v=nCVZHROb_dE&list=PLRqwX-V7Uu6bw0bVn4M63p8TMJf3OhGy8&index=5). 

The source code is [here](https://github.com/CodingTrain/website/tree/master/Tutorials/Processing/11_video). 

So, the blob was created under an Arraylist, and using the keys can decrease or increase the distance of threshold. The cold went through all the screens to look for the pixels that match the color we pointed, and then a square blob will pop up on the similar color. When blobs are close to each other, they merge into a bigger blob. I added a PVector to show the pixels in the blob, and it looks like x-ray photo.

Here is a screenshot of the update on my final project:
![](images/yzhu_images/1.jpg)
![](images/yzhu_images/2.jpg)
(Blobs merge into each other when the distance of threshold is close.)

I think it’s a very good start for me to explore the design of a cooler blob which can turn user into something else on the screen. For example, I can try to conduct an art piece to let people realize how they are often captured on security camera; or what it looks like with obesity; or how human relationships can build up a community to construct a bigger picture.

I can probably add one more Arraylist for another PVector that responds to the merge of blobs. For example when the blobs collide it sparks.


## Monday, April 22, 2019
### Week 11 Journal 21: Inspiration: Microsoft Kinect

Except the computer vision that I have been exploring, I also found Daniel Shiffman’s tutorials on [Kinect and Processing](https://www.youtube.com/playlist?list=PLRqwX-V7Uu6ZMlWHdcy8hAGDy6IaoxUKf). 

This playlist covers how to use the Microsoft Kinect depth sensor (both version 1 and version 2). At present, the videos cover how to work with the raw depth data using Processing.  It also covers skeleton tracking with the Microsoft SDK on windows, as well as how to work with the Kinect in p5.js.

Sadly, I don’t own a Microsoft Kinect depth sensor, so I can’t really run the result to see how it looks like. But, I think so far it’s good for me to learn more about the pixels. As far as I understand, the Kinect works on detecting pixels and pixel sorting to map out the depth of images.

## Tuesday, April 16, 2019
### Week 10 Journal 20: I turned myself into a gorilla!

I really enjoy the final assignment of pixel sorting and image manipulation. I made a mouse-triggered interactive mirror (I used still image of myself instead of live camera, so not exactly a mirror) to turn myself into a gorilla. According to the requirement, I used pixel sorting, filter() to invert the image, brightness() to dissolve the image and saturation() to make it exaggerated.

The result turns out good! I can show the process of my face turning into a monster. Swipe left will show my original face and moving right will turn into the gorilla. Pressing “s” key can also save the screenshot.
![](https://i.imgur.com/irXmjHf.gif)

I have already been thinking about using a lot of headshots to create a horror music video! Probably I will make one for Gorillaz’s song. Super excited!
![](https://static.stereogum.com/uploads/2014/07/01bff2a9-608x547.jpg) 

## Monday, April 15, 2019
### Week 10 Journal 19: Inspirations

As I mentioned earlier in my journals, I work and live few blocks away from the [Coolture Impact](https://www.cooltureimpact.com/), an interactive public art platform at Port Authority Terminal. 

One of the interactive artwork featured recently is Stardust Wishes. It offers visitors a unique experience of this emerging art form. By moving, dancing, waving, or pointing, visitors create their own spectacular light show. Whether shooting holiday fireworks across the massive screen, effortlessly creating swirls of kaleidoscopic colors with a wave of the hand, or swaying an abstract deco cityscape of light, they are essential participants in a unique artistic experience.

![](http://noirflux.com/wp-content/uploads/2019/02/MVI_2551.MP4.00_04_17_43.Still002.jpg)

Stardust Wishes also offers the visitor the opportunity to see and capture themselves through the magic of Stardust Me!, a unique selfie photo booth that will capture their image surrounded by fantastic effects and actually incorporate themselves within the artwork.

The last time I mentioned about the project, I still have no idea how it was made, or whether the motion was detected by Leap Motion or any other form of fancy motion detection cameras.

Now, after playing around with computer vision, I think it’s possible for me to recreate something like it.

I was watching [Daniel’s tutorials](https://www.youtube.com/playlist?list=PLRqwX-V7Uu6bw0bVn4M63p8TMJf3OhGy8) on computer vision, and I was able to find some very cool code to play around with the idea of motion tracking, color tracking, and pixel sorting. I want to keep explore the possibility of creating interactive art using the combination of these three. I also want to learn how to export the project into large resolutions to be projected on a wall, like the Coolture Impact projects.


## Tuesday, April 9, 2019
### Week 9 Jouranl 18: Thoughts on Final Project

For Final project, I want to keep exploring the live camera interaction artwork with Computer Vision and P5JS. I want to show my capability of creative coding in use of conditional loops, arrays, PVector, images, and imported libraries.

Here are some of my ideas for final project, I will eventually pick one from the list below:

1. For my UX design class, I want to keep exploring the possibility of interactive selfie stickers. I want to be able to animate images and sound.

2. As an amateur musician, I want to try out audio visualization to create VJ templates for future live concert and music videos. Maybe the audio library and Computer Vision library can be working together? I suppose that’s going to take a lot of computer storage.

3. As a multimedia journalist, I want to create an interactive data visualization for an upcoming report on the increasing challenge for foreign students to get an H-1B work visa in the US. I have the visa-related data from last year, and I want to visually show how many applicants have been experiencing hurdles during the process.

I also want to know how to export the Processing works to website and mobile devices for prototyping.

## Monday, April 8, 2019
### Week 9 Jouranl 17: Inspiration

I have been browsing other’s interactive artwork and tried to get inspired for the final project. I was searching “camera motion” on OpenProcessing, and here are some of interesting projects that I found:

This is [Camera motion](https://www.openprocessing.org/sketch/434623) to MSA by Tim Groote. The live camera images are transformed into rainbow color particles and fog which looks pretty cool. Tim coded in Javascript, and I was able to copy the code to P5JS web editor.

[This one](https://www.openprocessing.org/sketch/433957) is also coded by Tim Croote. The dots are all over the screen, and camera movement will transform dots into lines. Again, it’s coded in Javascript and can be recreated in P5JS web editor.

However, I found many examples found on OpenProcessing cannot work while my browser keeps popping up “Uncaught TypeError: Failed to execute 'createObjectURL' on 'URL': No function was found that matched the signature provided”. I tried to copy the code to the P5JS editor, but it still doesn’t work.

I also found Daniel Shiffman’s [tutorial videos](https://www.youtube.com/playlist?list=PLRqwX-V7Uu6bw0bVn4M63p8TMJf3OhGy8) on Computer Vision. I was watching these videos for my midterm project, and I still need to look into his Blob examples.

## Tuesday, April 2, 2019
### Week 7&8 Journal 14&15&16: Midterm project process documentation

In this journal, I will document the process of my project-making for midterm.

Firt of all, I had the idea of making an AR selfie app for my UX Design class, which aims to make something for real people in Dumbo, Brooklyn, and addresses on climate change issues.

My plan was to make an AR selfie app for Dumbo visitors to engage them explore the area by collecting AR selfie stickers at different spots. The stickers will only be unlocked on site. When they took the selfie, the app will automatically generated a climate-change-themed poster, saying something like "This is how Dumbo look like in 80 years due to the sea level rising caused by climate change." The app will be part of the "Dumbo Selfie Challenge" social campaign, like the ice bucket challenge, to get viral on internet and make some changes to help protect our planet.

Here is an early [prototype](https://www.youtube.com/watch?v=ECLqdp6bo70).

After a series of user testing, I figured that to make the stickers collectable, I need to cooperate with a popular franchise, like PokemonGo. So I chose Spongebob. 2019 happens to be Spongebob's 20th anniversary, and the undersea animation is a perfect match for showing Dumbo undersea.

![](https://www.latimes.com/resizer/AXYvPAjRRvcTEjMwTfzkxGBgHEM=/800x0/www.trbimg.com/img-5c623424/turbine/la-et-hc-spongebob-20th-best-year-ever-2019021-001)

To make the selfie app prototype, I found Daniel Shiffman's workshop materials on [Face Detection](https://github.com/JudeXSYD/Face-It) in Processing.

There was a lot to read and watch, since everything was brand new to me. I even thought about using a screenshot of myself as a background instead of live camera with facial detection functions to focus on all the techniques I have already learned before midterm.

But, after a week of playing back and forth of the preset examples, I figured out how to add images to my face and change the size of image according to the depth between me and the camera.

I tried out the traditional square to crop the face, the emoji (of course), and even Kim Jeong-eun's face.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3b870f9619aff702a8b6e/1554233484517/Square.gif?format=1500w)

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3b8ec71c10b120c1ed805/1554233588449/Frog.gif?format=1500w)

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3b935355e980001da6c15/1554233659387/kim.gif?format=1500w)

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3bbc839259b00013e47b9/1554234320321/spongeface.gif?format=1500w)

To make the app more interactive, I made a group of bubbles with Array and PVector. The bubbles will respond to mouse clicks and feels like the real bobbles undersea.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3b9b3e4966b6d86aadae2/1554233792987/Bubbles.gif?format=1500w)

Everything looks great until I was trying to put everything together. First of all, Processing crashes every time when I tried to import two libraries at the same time. I presented my work in class and got help with enlarging the program storage.

Secondly, when I was finally able to put everything together, the facial detection functions won't show up on the screen. I tried multiple ways of rearranging the code, but neither way works. So I have to get some help from the teaching assistant.

The TA was super helpful. He told me the problem was the difference between video size and openCV size. They must remain exactly the same. He also showed me how to use pushMatrix and popMatrix to properly frame the images.

The TA also showed me how to make simple animations by using PVector to rotate the stickers.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3bb5feb393132c371af93/1554234215745/spinning+frog.gif?format=750w)

In the final product, I didn't use the stickers to cover the user's face, but to let the characters from Spongebob to stand on the user's shoulder.

During the coding process, I also had some problems with the math, since the video needs to be scaled twice (e.x scale(2);) and pixels need to be translated horizontally to the right. (e.x translate(-200,0);) When I was trying to make the buttons, I have to put in the numbers to try out whether they are properly lined.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3bc3853450acb87cefc45/1554234429465/Screen+Shot+2019-04-02+at+3.46.48+PM.png?format=2500w)

I also confused myself a little bit with the function of mouseClick. I imagined this prototype will be put in use of a smartphone application, so I coded mouseClick for all the interaction. When I try to reset the screen with mousePressed, I forgot it was also used for push away bubbles. So I realized I need to make separate buttons for each function.

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3be694e17b62b6db24601/1554235173574/final+bubbles.gif?format=750w)

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3be9108522972c58b8627/1554235036608/patrick+star.gif?format=750w)

![](https://static1.squarespace.com/static/572105bfe32140c2166a88cb/t/5ca3beb49b747a3a1ae07fd3/1554235069177/spongebob.gif?format=750w)

In the end, I am very satisfied with the final product. I fulfilled my goal of making an AR selfie prototype that can load vector images according to facial detection; the stickers can be switched with buttons; the bubbles are interactive with user's touch; the photos can be saved with the camera icon... Now, I am confident to use variables, arrays, classes, conditional statements, and code some sort of interaction, and even teach myself how to do things that I didn't learn from the class. I still could not believe I could reach this point only half way through the semester. Of course, there are still a lot to improve with the code structure and readability. For example, I could have created a class for the buttons, instead of coding one by one. I could have leave one more spot for reseting the screen with no stickers. Still, I am super satisfied with what I am capable of doing right now, and I am super looking forward to what I can do in the following few weeks.


## Tuesday, March 12, 2019
### Week 6 Journal 13: Midterm Update-Face Detection

So, I found Daniel Shiffman’s workshop class six years ago at ITP on [Face Detection](https://github.com/JudeXSYD/Face-It). 

I am not sure if the techniques mentioned are still up to date, but it’s a good start for my research on how to use Processing to make an AR animated sticker.

The course materials led me to the OpenCV library: [https://github.com/atduskgreg/opencv-processing](https://github.com/atduskgreg/opencv-processing)

OpenCV for Processing is based on OpenCV's official Java bindings. It attempts to provide convenient wrappers for common OpenCV functions that are friendly to beginners and feel familiar to the Processing environment.

Some [examples](https://github.com/atduskgreg/opencv-processing/tree/master/examples ) that are extremely helpful:

* LiveCamTest
Access a live camera and do image processing on the result, specifically face detection.
[Code](https://github.com/atduskgreg/opencv-processing/blob/master/examples/LiveCamTest/LiveCamTest.pde)

* FaceDetection
Detect faces in images.
[Code](https://github.com/atduskgreg/opencv-processing/blob/master/examples/FaceDetection/FaceDetection.pde) 

* DilationAndErosion
Thin (erode) and expand (dilate) an image in order to close holes. These are known as "morphological" operations.
Code: https://github.com/atduskgreg/opencv-processing/blob/master/examples/DilationAndErosion/DilationAndErosion.pde

* Detect Face in Live Video
[Code](https://github.com/shiffman/Face-It/blob/master/OpenCV/LiveFaceDetect/LiveFaceDetect.pde)

These help me a lot on the first try of facial detection in Processing.

## Monday, March 11, 2019
### Week 6 Journal 12: Midterm update-What we learned so far

I want to make an animated filter in Processing that can be applied on an AR environment. First of all, how to make the animation?

So far I learned there are two ways to do so. First, I import some animated gif into the program. Second, I transform the images with function or Translation & Rotation. Or, a combination of both.

I think a better way to make something for midterm is utilize everything we learned until now.

So I will probably try a stastic portrait image first to use as a background picture for the prototype.

It means that I won't be spending a lot of time on learning new things that we haven't covered in this class so far.

I think this is very important so that I can new shifting my main focus to how to utilize the examples and homeworks that I have did before.

## Friday, March 8, 2019
### Week 5 Journal 11: 1-Page Description about Midterm Project

For the midterm project, I want to make something that can be part of an ongoing project of mine. I am proposing a Dumbo selfie challenge social campaign that engage people to explore Dumbo, take selfies with collectable AR sticker/frame/filters, which can only be unlocked on site at certain spots. The spots include famous Dumbo attractions, stores, coffee shops, bars, public park, etc. The AR sticker/frame/filters are underwater-related elements or scenes. The idea is to let users know how Dumbo looks like underwater in 80 years due to the climate change. According to [scientific research](https://www.dailymail.co.uk/sciencetech/article-5040895/New-York-map-shows-parts-city-water.html), by 2100, the estimated 500-year flood height would be 17 feet (5.2 meters), and by 2300 it would be about 50 feet (15 meters).

I have already made a really rough prototype which can be checked [here] (https://www.youtube.com/watch?v=ECLqdp6bo70). 

So far, the components for this project includes an App with location and AR function and a website with data visualization for the campaign. To get people interested in this campaign and have the urge to explore different places like a treasure hunt, I need really cool designs of those AR sticker/frame/filters. I want to show the Jane’s carousel undersea, the sea waves rushes to the screen, a school of fish swimming around the user, etc. I hope those AR sticker/frame/filters can be animated, artistic, interactive, and informative.

Here are some inspirations that are made by Processing and p5.js:

[https://www.openprocessing.org/sketch/576489](https://www.openprocessing.org/sketch/576489)
[https://www.openprocessing.org/sketch/654366](https://www.openprocessing.org/sketch/654366) 
[https://www.openprocessing.org/sketch/670863](https://www.openprocessing.org/sketch/670863)   
[https://www.openprocessing.org/sketch/611317](https://www.openprocessing.org/sketch/611317) 
[https://www.openprocessing.org/sketch/524516](https://www.openprocessing.org/sketch/524516)

For the midterm, I want to challenge myself making one or more of the objects belows:

1. An animated wave based on Perlin noise.
2. A school of animated fish that swims back and forth in the screen.
3. Make a simple AR sticker demo in Processing with facial-recognition.

I need more research on making animation and AR demos in Processing, and how to export them to other website or smartphone.


## Tuesday, March 5, 2019
### Week 5 Journal 10: Robert Hodgin Flight 404

Today, it's my turn for the research presentation. One of the artists I chose is Robert Hodgin.

![](http://01sj.org/files/2010/03/hodginweb.jpg)
Robert Hodgin and his cat

Robert is the Interactive Director and Co-Founder of the Design + Technology studio Rare Volume, a Design & Technology Studio in New York City. Graduated in 1998 with a degree in Sculpture from the Rhode Island School of Design. His work ranges from simple 2D data visualizations to immersive 3D terrain simulations. His primary interests include theoretical physics, astronomy, particle engines, and audio visualizations. He works in Cinder, OpenGL, and GLSL. Hodgin’s own, highly absorbing website is Flight404, apparently named after either the familiar error code or the hijacked Japanese airline Flight 404 in 1973.

I found him very interesting becuase his [personal website](http://roberthodgin.com/) have super detailed explanations for his projects.

![](http://roberthodgin.com/wp-content/uploads/taxi_08.jpg)
Screenshot of Taxi, Taxi!(2016)

[Taxi, Taxi!(2016)](http://roberthodgin.com/portfolio/work/taxi-taxi/) is a digital installation featured on the 3-story display housed within Samsung 837, the new Samsung Experience Center located in Manhattan.

This project uses NYC Open Data taxi data plotted against routes created with Open Street Map which is displayed within a 3D model of New York City. It is designed to run in realtime and was created with the Cinder C++ coding framework.

By the way, I looked up and learned Cinder is a free and open source library for professional-quality creative coding in C++.

Another cool project he did was [Adobe Remix(2015)](http://roberthodgin.com/portfolio/work/adobe-remix/).

![](http://roberthodgin.com/wp-content/uploads/06.png)
Screenshot of Adobe Remix

He explained in details how he came up with the idea, doing the scratch, how he solved technical problem with other artists in collaboration, and how he learned things by himself to finish the project. I feel very relatable reading his notes. It gives me hope that if I could have the same passion and patience for one single project, I should be able to create some fancy stuff like he did.


## Monday, March 4, 2019
### Week 5 Journal 9: Lauren McCarthy

When I was watching this week's video about p5.js, Daniel Shiffman recommended another great coder on earth: Lauren McCarthy, who created p5.js.

![](https://payload550.cargocollective.com/1/19/625408/13312174/LAUREN.gif)

Lauren McCarthy is an American artist and computer programmer. McCarthy's work explores the impact of technology on individual identity and human interaction. In "Follower", a 2016 work, users could use an app to voluntarily request a person to follow them around New York for an entire day, without knowing the identity of the follower. In her 2017 work "Lauren", she installed cameras, microphones and speakers in her own apartment, then interacted with visitors by performing the role of an Amazon Alexa-styled virtual assistant. In the work "How we Act together", a collaboration with Kyle MacDonald, encourages viewers to follow computer-generated prompts to interact with video persona by nodding, screaming, greeting or making eye contact with the projection.

McCarthy is just so cool in many ways. I like how she started her work based on social critics about real world problems. Human-machine interaction has been brought into a new level after AI being applied to all industries. Cameras everywhere. Censorship everywhere. Social media for everything. Do we feel more comfortable being watched by human or machine? What's the principle for privacy in the digital age?

These are the questions we need to think about, and we can keep asking the questions by creating artworks like McCarthy's.


## Tuesday, February 26, 2019
### Week 4 Journal 8: Today I created a drawing machine!

For the Drawing Machine project, I reproduced Piet Mondrian's "Composition with Red, Blue and Yellow" (1930). I chose it because the colors are so beautiful.

![](https://upload.wikimedia.org/wikipedia/commons/thumb/a/a4/Piet_Mondriaan%2C_1930_-_Mondrian_Composition_II_in_Red%2C_Blue%2C_and_Yellow.jpg/400px-Piet_Mondriaan%2C_1930_-_Mondrian_Composition_II_in_Red%2C_Blue%2C_and_Yellow.jpg)

A well-known work of, Mondrian contributes to the abstract visual language in a large way despite using a relatively small canvas. Thick, black brushwork defines the borders of the different geometric figures. Comparably, the black brushwork on the canvas is minimal but it is masterfully applied to become one of the defining features of the work.

Here are my analysis on the components of this painting:

####Lines and shapes:
Big red square, the blue rectangular under the red's left corner, the yellow rectangular under the red's right corner, and four other white rectangulars fill out the space. The rectangulars have black strokes. Two strokes are thicker than others.

####Color in RGB:
* Red (210, 23, 36)
* Yellow (245, 208, 47)
* Blue (9, 76, 149)
* White (223, 227, 226)
* Stroke (0)

####Texture:
On canvas. No reflection.

####Note on the design of drawing machine to recreate this art piece:
I wanted to make a drawing machine to randomly recreate the composition. The shapes are going to relocate themselves according to the randomly assigned big red square. It took me a while to figure out how to caculate the coordinate for each shape. The hardest part of this project is that I couldn't find a good place for using recursion. So I created a circle pattern in background. Also, I am having trouble writing a function to export the image. I wonder if there is a screenshot function in Processing?

## Monday, February 25, 2019
### Week 4 Journal 7: Tech problem form The Wandering Earth(2019)

This week, I interviwed Guo Fan, the director of China's first homemade sci-fi blockbuster--"The Wandering Earth"(2019).

![](https://d1oyefh7iseipu.cloudfront.net/amcpp/cinema/movie/image/11254.jpg)
(Poster of The Wandering Earth)

Having already grossed $650 million, "The Wandering Earth", adapted from Hugo Award winner Liu Cixin’s short story [CHECK: not novel], is the second highest-grossing film in Chinese box-office history and considered by many as a pioneer for a new era in Chinese sci-fi.

The film plots a desperate mission to save planet Earth from being devoured by the dying sun by propelling it out of the solar system and into a new star system in the remote galaxy.

During the interview, the director mentioned a very interesting coding problem he encountered during the production:
how to make 100 screens turn on and off at the same time?

![](https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmXfcJqj-dps_N5lqkRdbCeoNhOQ0Vp_Al9WiAkSZZ3dRlgZQZ)
(Screenshot from "The Wandering Earth". There are more than 100 screens in the space station set.)

Guo said, right now, China doesn't have a Hollywood standard UI team to help design the interface used in filmmaking. They have to purchase the screens, connect the cables, and code the program all by themselves.

His team couldn't figure out how to use one button to control different screens which are showing different content at the same time.

In the end, he said there were a mannually controled laptop behind each screen.

I thought about "class" in Processing to solve this problem. 

A class is a composite of fields (data) and methods (functions that are a part of the class) which may be instantiated as objects. The first letter of a class name is usually uppercase to separate it from other kinds of variables. 

If the director is able to code a program in Processing, he should be able to name "class" for the screens. The screens should be the variables, and he can use function to control the different content to be displayed on each screen.

I guess it's much hard to practice in film set. But, with the learning of Processing, I think it's highly possible that we can solve some certain practical problems in the future.

## Tuesday, February 19, 2019

### Week 3 Journal 6: Today I (maybe) finished my first game! 

It took me almost two weeks to catch up all the coding concepts and techniques to make a super simple game in Processing. It feels like the debugging process takes centuries, but I am glad that I made something that looks like a game! Yay!

It's really unbelievable. While I was looking for reference online, many students say that making a game is like their final project for their very first Processing coding class. But we are able to make one by week 3. 

Surprsingly, I feel that coding is not the hardest part during the game making process. I actually spent more time on concepting what the game should be about and what variables and functions I should use to make it fun. This really reminds me of my daily job as a journalist--the hardest part is how to find the story. A good story can only be told when the story itself is good.

I went to cover the [New York Tory Fair](https://www.toyfairny.com/) these days, and a STEAM toy exhibitor really inspired me. He told me in an interview: Coding is important to us, because computer is the most powerful tool in our society, like pen and paper used to be. If you are able to code, it means that you are able to command computers. With the ability to code, you are able to use the most powerful tool in the world to create whatever that's gonna change the world.

![](https://thumbor.forbes.com/thumbor/960x0/https%3A%2F%2Fblogs-images.forbes.com%2Fandyrobertson%2Ffiles%2F2019%2F02%2Ftoyfair-1.jpg)

Even though my very frist game is really shitty, and I still have tons of work to catch on, I finally get the idea of what I am doing and what I should do next. Hopefully I can be able to code soon, like I am able to write and shoot.

## Monday, February 18, 2019
### Week 3 Journal 5: Coolture Impact
I came across an interactive display named [Coolture Imact](https://www.cooltureimpact.com/) on 42nd street, 8th Avenue. According to the website, it is "the largest interactive public art platform that intertwines reality and fantasy on the windows of the Port Authority Bus Terminal in Times Square."

Coolture Impact is an incubator that explores and exploits new technologies, art content and social interaction. It creates a new paradigm in storytelling, where digital art is activated by, and exposed to, a large audience. Viewers are invited to experience and interact with art in a personal and exciting way to become an intrinsic part of the soulful artworks of our talented, featured artists.

Since I work and live in the neighborhood, I have seen at least two different projects being featured on the interactive screens. The one impressed me most is a doodled New York City streets in simple colors. There are also ballons flying randomly on the street, and it looks like interacting with the passengers. I tried to wave at the screen, and the ballons were flowing my hands.

![](https://www.leyard.com/media/1187128/coolture-timessquare.jpg)

I wonder what techniques used for this kind of installation? What coding language does it use? Can Processing do something like this? Can I make something cool with Processing that can be featured on this screen one day?

## Tuesday, February 12, 2019
### Week 2 Journal 4: Self challenge: Thinking in Math

First of all, I found this [Macdown reference](https://macdown.uranusjr.com/blog/macdown-help/) that is very helpful.

OK. The challenge. Since I have no background in coding, my very first challenge in coding is to think like a computer.

According to Professor Stearns, computers operate with math. They can only understand human's order translated with math. As a liberal art student for whole my life, it's extremely hard for me to do that. (Chinese people are good at math is a big stereotype. I am not.)

So, to train myself think like a computer, I am practicing how to use coordinate to locate an image on diagram instead of just doodle one on paper; instead of simply draw something bigger, I am considering what amount of components to increase to achieve a certain amount of larger size. I am also drawing mind maps to visualize logics behind my behaviors. 

Since we are moving faster on the chapters, I am trying my best to adjust my logics. 

>`if (JudeHungry > 50 ) {`
>>`eatSomething`
>>>`else {
>>> goToSleep;`
>>> 

## Monday, February 11, 2019
### Week 2 Journal 3: What program is that?

So, I looked through professor Stearns' website and found [this artwork](https://phillipstearns.com/artwork#/ayearincode/) very interesting:

![](https://static1.squarespace.com/static/544a9357e4b0e537e01f1381/54ab0ab1e4b0f4be675d3ec5/55bbf1fde4b09f3341eed794/1438380561710/vectorDisplace001.png?format=2500w)

The website didn't say much about what program used to create this cyborg oil painting. Can we do something similar with Processing? I am super excited to know how!

5/13 UPDATE: OK, now I learned that this is pixel sorting coded with Processing.

[Here](http://datamoshing.com/2016/06/16/how-to-glitch-images-using-pixel-sorting/) is a blog that I found that explains in details about datamonishing for Glitch art in Processing.

## Tuesday, February 5, 2019
### Week 1 Journal 2: Jude's inspiration

I am a full-time multimedia journalist who covers US-China related stories. My job requires me to be inspired by all the local and international media and news agencies. So, I am really into New York Times, New Yorker, VOX, VICE, and many Chinese media companies, such as Xinhua News Agency (新华社), South China Morning Post（南华早报）, and some social media channels like 当下频道 (sorry I didn't find their English name). I read their stories and watch their videos on a daily basis to get story ideas. I want my work to go viral and engage social awareness on some topics. Last year, I did a [short documentary](https://www.facebook.com/watch/?v=10156444655351291) on how Trump's immigration policy has been impacting millions of hardworking international students in getting their work visa.

Recently, I am also inspired by NetFlix TV shows such as: "Black Mirror: Bandersnatch" and "Russian Doll". I am amazed by the concept of interactive storytelling. Few years ago, I took an interactive storytelling class with [Eko](https://helloeko.com/). There are many great projects like the "Black Mirror: Bandersnatch". The company has been exploring interactive storytelling in use of commercials, music video, and short films for many years. I think people are going to get bored with the passive viewership soon, and interactive storytelling is going to be everywhere.

I am also inspired by "Summer Wars" (2009) and "Ready Player One" (2018), which both addressed on how virtual reality gaming could give us a platform to live a second life. Even though the VR headsets are still in its developing stage, I hope I could be capable of making VR stories that is not only a 360 video.

![](https://media.giphy.com/media/3tMxUacS1ahcNSdBVh/giphy.gif)
A clip from "Ready Player One" (2018)

Also! I made my very first sketch in Processing for assignment one. I coded (not drew) a pig house:
![](images/yzhu_images/pighouse.png)

It was super challenging for me, because I always doodle simply on a paper. I am used to see the magic happens with the movement of my hand and the ink from a pen. This was the very frist time that I drew a picture with calculation of the coordinates and length of lines. Images in my mind are converted into computer languages which is based on math. I started to view the world differently, which is an amazing experience.


## Monday, February 4, 2019
### Week 1 Journal 1: About Yundi Jude Zhu

![](https://66.media.tumblr.com/2f7033d432826a8fc7ef20bf626a5c85/tumblr_nus14aE8YX1uefyhgo1_1280.jpg)
Jude's crazy selfie

Hi!

My name is Yundi Zhu, or Jude. I am originally from Beijing, China, and has been living in NYC for four years. I graduated with a B.A in Communications at the University of Colorado Denver, and a M.A in Media Studies at Pratt Institute. My professional history includes positions in journalism, advertising, marketing, public relations, and music production. My work varies from viral short videos to integrated digital storytelling.

As a full-time multimedia reporter and a freelance video creator in New York City, I am taking my second master program at New York University to explore how multimedia storytelling could impact public consciousness and address social justice issues through the building of digital communities. Since I don't have any CS background, I am interested in learning anything about coding. I want to know how to build an interactive platform, as simple as a website, or as complicated as an art installation, to better tell a multimedia story.

One project I aspire to is this interactive story: [Bhumika Can Speak For Herself](https://projects.asiaweekly.com/bhumika-can-speak-for-herself/) 

Bhumika Shrestha is transgender rights activist and politician, and the first Nepali to travel abroad on an "other" gender passport. Nepal's LGTBI community has won several recent victories. The country now provides a third gender option on official documents, and is the first in Asia to explicitly protect gender and sexual minorities in its constitution. This interactive project allows audience to "live chat" with Bhmika, and ask her any questions.

If you are interested in learning more about me, please check out my website: [www.juuud.com](http://www.juuud.com/) and my [LinkedIn](https://www.linkedin.com/in/juuud/).

Thank you!