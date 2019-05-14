## Last Update 5/13

I decided to keep the circles as they are and not change them to a PImage because I like how the user can interact with them after the initial drawing on the screen. Some updates I did add were adding instructional text on the screen so when it launches the user knows what to do. Once the mouse is clicked, the text goes away. I also added in sound to make it a more exciting experience and I looped it so it will never stop.

I think the next step with this is to learn how to make the bubbles move with a camera so the user will not have to press a mouse, they will be able to move in front of the screen. If you have an example of this, please let me know! I want to see if I can make this work. I learned a lot in this class, and I'm going to try to continue making projects to see how far I can push myself. Hope You have a great summer!

Nicole 

![](images/nimeth_images/watercolor0743.png)


## Final Watercolor Serenity 5/5


After numerous tries I finally got it to look more like a watercolor effect. I couldn't figure out how to blur the circle, so it wasn't such a hard edge.  I  put delta into the code to make the circle run away from the mouse when they are on the screen and have it grow, shrink and disappear.

I chose to go with green and blue to have a more calming experience. I decided to have the fading out, and the mouse moving the circles off the screen slow, so it becomes more of a relaxing visual to watch and interact with. 

I was also thinking back to what I proposed, and I think this would be a cool installation if the user walked by the screen and that triggered the bubbles growing and fading out. I think that would work better than trying to get cameras picking of human emotions.

Here's a still of the final project (just imagine it floating in different directions)

![](images/nimeth_images/watercolor0212.png)


## Working towards the final product  5/1 

During class, I figured out how to make multiple particles come out at once and making the colors change. But once I drew the particles on the screen, it would not continue to move, and the user could not interact with it after they drew it.  I did figure out how to get the particles to fade out over after a while on screen. 

What I am trying to make by Tuesday is more movement on the screen by adding in noise and having the circles expand and collapse. I also want the user to be able to interact with the circles once they are on the screen and are fading out. I am also trying to get this closer to the watercolor effect that I propose at the beginning of the project.

Here is where I am  currently at 

![](images/nimeth_images/watercolor0273.png)


## This weeks plan 4/30

Yesterday I met with Che-Yu and we went over the particle system and how to set up the sketch correctly so you can control a lot of different elements and make it an interesting interaction. By the time I got home I wasn't able to really modify the code to what I want it to be. 

##### My goal for this week is: 

1.  make my code have many particles come out at once
2.  have the particles die out over a period of time/ stop and
      have them move in different directions using noise. 
3. make the particles start from big and reduing the size over time      
4.  create a color scheme 
5.  create another user interaction like having the particles move away
      from or towards the mouse 
      
## Figuring out the code 4/26

Over the weekend I spent a lot of time taking the code I found for the drawing machine apart. I was able to create an array list of particles, get them to be random sizes and fade out over time but this still wasn't the ultimate goal. I needed to add acceleration in different directions and get multiple particles going in different directions when the user clicks and drags. I got stuck on where to place this code so I ended up making an appointment with the TA to make sure my code was making sense. 

Here's what I coded before I went to go get help:

The circles starts out darker, I just couldn't take the picture quick enough!  

![](images/nimeth_images/fading_circles.jpg)

## Trying to break apart code 4/22

This week I spent a lot of time researching over physically trying to make it work in processing. I did strip down the drawing machine that I built for the midterm and decided to focus on one "brush." I added in a new picture to test out, but I'm running into problems with that. 

I do not think the PImage is the best way to go with this project.  I made a dummy concentric circle to try out to see if this is the direction I should be going in. Currently, all it does is follow the mouse, and it pulses.  But I'm trying to break down the codes that I saw on open processing to figure out the logic for having the circles or hopefully the watercolor brush continually move around the screen once the users' release the mouse click.

I know I need an array for this, so that is what I'm am going to be focusing on now.

I would show you a picture but it would just be a circle 

## Starting the final(before coding) 4/20

Before I started coding, I was looking for some examples of what I was trying to achieve. One project stood out to me on open processing called blue growth. When the user clicks and drags circles start to move, and they continue to grow for a few seconds then stop. I want the line or whatever the user wants to draw to move on the canvas continuously. 

Here's a picture of what it looks like

![](images/nimeth_images/blue_growth.jpg)

[link to try it out!](https://www.openprocessing.org/sketch/178381)

Also while I was searching through I stumbled upon this other project called frozen brush which has the "line" that the user draws stay on screen for a few seconds and then fades out. I think this is more of what I am going for but I want to figure out how to keep is moving all over the screen until the user clears it to start over,

Heres a picture of this experience
![](images/nimeth_images/frozen_brush.jpg) [link to try it out!](https://www.openprocessing.org/sketch/413567)

## glitch art/ pixel sorting? 

While trying to figure out how to make glitch art I was having a hard time figuring out how to call the columns of the x and y pixels. When I was trying to find some help at making it like we saw in class I stumbled on sampling which loads the picture one pixel at a time. I made my image appear one pixel at a time building upon itself and included alpha so you can see through the previous pixels. I finally got the image to randomly place the pixels on the screen. 

This is the end product that I got 

![](images/nimeth_images/pixel.jpg)

## Final Project Proposal 

Stress is everywhere 

I want to make a installation that can help people take a minute to destress and clear their thoughts for a few minutes. For example, if it is a negative emotion the panel will be calming.  

I first wanted to achive this by running pictures through a machine so the computer can reconize emotions so it can the draw a abstarct picture. 

But that is not going to happen in this time frame so I want to make a brush that is watercolor like and have it keep moving around the screen until it eventually fades out. 

I want to try to use the code I already created for the brushes I made but I'm not sure if that is the best way to go because I was having trouble with the PImage leaving a black mark.  



## Refection 4/1

I ran into a lot of problems while coding this drawing machine, but I am happy with the final product. Once I figured out how to load the brushes in and get the pushMatrix/ popMatrix to work it was simple to modify. The one problem that I still can not figure out is how to make the color change with load pixels. I think I was just not sure where to place it into the code. But even when I was working on it with Che-Yu, all the pixels were not changing color. Even though I could not figure it out this project was a great learning experience. 

![](images/nimeth_images/newyork.jpg)


## Progress 3/30

Over this weekend I tried a few different ways to try to make the brushes change colors. I went back to the way Che-Yu showed me, but it still wasn't working the way that I wanted it too. I know I should have reached out earlier to fix this problem. I think it has to do with using a png instead of building the brush directly in processing. 

In the end, I just ended up creating three more png brushes in illustrator and changed the color their before loading it into processing. I achieved the look that I was going for with this method but I know it is not the most efficient way of coding and it is annoying if I want to change the color.


## Progress 3/25

Since my brushes were first created in illustrator I am having trouble changing the colors. I went to Che-Yu to see if he can help me find a solution. We were using the load and update pixels but when it changed the color it still had black in it. I think I'm going to get have to make a library up top with different colors and link them to different keys. I still want to make some ink splatter key. I think I'll use the same logic I used for the Jackson Pollock Machine and just adjust the size and color of the dots. 

![](images/nimeth_images/picture1.jpg)


## Getting the brush styles right 3/21

Over spring break I was testing out different brush styles. At first, I thought all of the brushes looked the same but then I started to change the height and widths. That's when I started to see the different styles more clearly. I also figure out how to make the screen full size and created a key to "erase" the drawing by pressing 'e'. I wasn't sure how to figure out the key for delete but I'm still looking into it! This is the progress that I made so far.

![](images/nimeth_images/picture2.jpg)


## Progress 3/12

Yesterday I went to see Che-Yu Wu (our TA) and we talked through how to start to program the different brushes. In the examples that we went through we used the moused pressed function to make the start drawing different line and he taught me if-else statements to change to different brushes. I'm trying to take what we talked about yesterday and apply svg images to create a variety of brush strokes.

Here's an image of what we started to create

![](images/nimeth_images/brushes.jpg)

Here's a picture of one of the svg brushes that I'm testing out

![](images/nimeth_images/brush01.jpg)

## Mid-Term Progress 3/10

Over the weekend I didn't have a lot of time to start programming my project but I was thinking about what type of brushes I want to include in my piece and how I am going to differentiate them. I drew a lot of inspiration from markers. I want the final programmed piece to have the same effect as if the user drew it with a maker and not on a computer. So I want to try to have that faded maker look when the pen is not fully pressed down on the paper.

I also want to have at least 3-5 different brush sizes to give the users some variation while making their composition. I figured I would programme numbers 1 to 3 (or 5) with 1 being the thinnest stroke to 3(or 5) being the thickest. I also want to add in ink splatter that is in the second picture below.

Here are some posters that I was looking at

![](images/nimeth_images/Heavyweight-JillianAdel.jpg)

![](images/nimeth_images/she_matters.jpg)

## Mid-Term project 3/8

For my midterm project, I want to focus on programming different brushes in processing, to create typographical compositions. I first got my inspiration from Jessica Hische. She is an American type designer & hand letterer. You can see her work below.

![](images/nimeth_images/dig_the_earth.jpg)

##### Jessica Hische l [Here's some of her work!](http://jessicahische.is/working)


As I searched for more inspiration, I stumbled upon an article by SOSO which is an interactive design agency located in Boston and San Diego. One of the designers, Jackie Littman, developed hand lettering in processing for a holiday card. This look made me think of Jessica Hische's work immediately. Since I now know it is possible to create typography in processing, I wanted to explore this more.

![](images/nimeth_images/holiday-poster-art_1300.jpg)

##### Jackie Littman l [Here's some of her work!](http://jackielittman.com/)
##### SOSO l [Check them out!](https://www.sosolimited.com/)

From looking at the code, it seems like they made an SVG file to create the image. What I am going to need to make this project is creating different classes to it is easy to see the different brushes in the code. I need to have key commands to switch to different brushes. I'm not sure if I will be able to control the weight on the lines. I'm trying to make at least three different brushes, so it creates an interesting composition in the end.

## What I learned 3/3

When I start projects, I'm usually too ambitious. I ran into similar problems as last week, but I figured out arrays! (somewhat) It made it a lot easier for me to change the diameter of the circles. Still working on how to change the color by pressing a different key. Not sure if I can do it with the way I wrote this code.

I wasn't able to get the lines to make it look exactly like Jackson Pollock's artwork.I was looking at adding in images, but every time I tried it, it wasn't working correctly. I decided to go back to the basics and try to get the circles in an array(which I couldn't figure out last time) and also to make the circles appear in a different position and size.

![](images/nimeth_images/drawingMachine_jackson_pollock.png)

## Inspiration for paint machine 3/2
For this project I am focusing on the artist Jackson Pollock. He is an american painter who was a big part of the expressionist movement. I want to make a machine that makes similar art works.

![](images/nimeth_images/jackson-pollock-paint.jpg)
[Learn more about him here!](https://www.moma.org/artists/4675)

1. Figure out drawing lines, not having them dissapear until the user presses delete
2. Using up and down arrow to make the line thicker with the up and thinner pressing the down button
3. Changing color by pressing left to make it lighter and right to make it darker.

##### Jackson Pollock l Refelection of the Big Dipper
![](images/nimeth_images/reflection-of-the-big-dipper.jpg)

## Running into problems 2/23


I ran into multiple problems when trying to make the pattern of circles in my earlier post. When trying to draw circles on a curve, I could not get the code to work correctly, so I decided to try something a little easier.

![](images/nimeth_images/damien_hirst_square.jpg)

I went back to one of Hirst earlier spot works and try to make the random colors in a grid form. When I finally got the circles to be in a grid form, the way I did it did not use arrays. I was wondering if I used an array would I be able to control the circle color better and interactivity. But when I tried to put it into an array, I could not get the logic right, and the circles came into the frame on a diagonal.

I did get some color variation on the version without arrays. When the program runs the circles start out in pink, purple and reds. If the user clicks anywhere on the screen and holds the click down the circles turn to green & different shades of blues.


## Inspiration for dawing machine  2/21

![](images/nimeth_images/damien_hirst_circle.jpg)

Damien Hirst l Artist l [check his work out!](http://damienhirst.com/)

My inspiration for this week is from Damien Hirst who is a British artist mostly known for his spot paintings. I wrote about him below too! I really like his spot paints and how he uses light and dark spots to make it seem like the dots are in motion. From reading about these paintings, he never uses the same color twice but arranges them to be complimentary. I want to make a programmed "spot painting" so that the colors keep changing. 


## Coding astronaut game  2/19 


I finally got my collision to work! (after asking for a lot of help) What I learned this week is to ask for help soon instead of trying to figuring out everything on my own. This has been one of the more difficult projects so far, but I'm happy how it turned out. 

 

## Help! 2/18

It's been four days, and I still am not sure how to make the collision work. I've been researching and watching a lot of tutorials but even can not get the collision to work with the keypress function.

## Challenge your self 2/11

![](https://static.designboom.com/wp-content/uploads/2016/07/onde_pixels_8.jpg)

##### miguel chevalier (work above) [see more of his work here](https://www.designboom.com/art/miguel-chevalier-onde-pixel-unicredit-pavilion-milan-italy-08-01-2016/)
##### Miguel Chevalier is a digital artist who creates interactive art pieces. 

I really like interactive art installations. Last semester my team and I created a very basic installation. When  users walked under the projection and Kinect, the dots in the pattern moved. I want to explore how to make more interactive pieces using light and other materials in this class. I think if I had the right coding tools when developing this last semester it would function a little better and could have been a little more interesting. 


## Personalized Skincare 2/10

##### What program is that?

# ![](https://www.jwtintelligence.com/wp-content/uploads/2019/01/HERO_Screen-Shot-2019-01-15-at-3.38.26-PM.jpg?ratio=1.8)

L’Oreal created a sensor that measures skin PH levels so consumers can get a tailored product recommendation. I want to know how they built a sensor that could help everyone find products that work for their type of skin. They said they employ AI technology so I’m guessing L'Oreal needed to build a database on all different types of skin conditions, and once it scans closest to what the user has, they recommend a product.  

Johnson & Johnson is also releasing an app for personalized face masks. All users have to do is scan their face and Neutrogena ships the masks to the users' house. I’m assuming its similar technology as L’Oreal. I'm really interested in this new personal skin care since its a problem I’ve been dealing with all my life. 

[Read about it here!](https://www.jwtintelligence.com/2019/01/ces-2019-beauty-tech/?mc_cid=ca98a7660f&mc_eid=326a0c9e04)



## Post 2 Inspiration

### I draw my inspiration mostly from nature, typography (Jessica Hische), and modern artists such as Jackson Pollock and Damien Hirst. When I’m not sure what I want to do for a project I usually browse through [designspiration](https://www.designspiration.net/search/saves/?q=icon&qa=autocomplete&entered_query=icon&selected_query=icon&term_meta%5B%5D=icon%7Cautocomplete%7Cword%7C0). On this site you can type keywords in until you stumble upon something interesting. This site helps me figure out what I should do next for my side project. If you have time take a look! [brewed_nyc](https://www.instagram.com/brewed_nyc/)

*Heres some work from the artists I mentioned above*

Jessica Hische l Lettering artist l [check out her work!](http://jessicahische.is/working
)

![](http://jessicahische.is/content/02-working/04-Editorial/02-Washington-Post-40-eats/01.jpg)

Damien Hirst l Artist l [check his work out!](http://damienhirst.com/)

![](http://damienhirst.com/images/hirstimage/VeilofSimplicity_1_771_0.jpg)



## Hi!


I’m Nicole, and I’m a first-year student in the IDM program. I am really interested in data visualization. In this class, I want to learn more about how to pull data points into processing to make some kind of visual that people can interact with on the web. 

##### Here are some links that I found intriguing

###### <font size="2"> This is not interactive but a interesting visual of the US numbered highway system in numerical order 

<font size ="2">[Highway system](https://external-preview.redd.it/mp4/pjWoSDld2pN5Q4OqLUU5_8glhhkb34CxTZIQlbC3KAM-source.mp4?s=df2476bd05411e7459ea43b1485381ef05300370)

###### <font size="2">Interactive flight map of 50 of the worlds busiest airports by passengers traffic around the world. 

[Interactive Flight map](http://flightroutes.geographica.gs/)

###### <font size="2">’See the World through the Eyes of your Phone’ Kim Albrecht visualizes sensor data of how machines experience the world.

[Artificial senses](https://artificial-senses.kimalbrecht.com/
)
