# Silu Xu

## MAY 13th-finalweek
### 1.
I am pretty surprised and satisfied with what I have got so far. When I first started, I once worried about how to extend my idea and make the project more functional and interactive (which is the problem I have in midterm). I talked to Cheyu at that time, and he told me there is always more to add. Just do the ideas you have first. 
And then, through the process of learning in every workshops and officehour, I found that when I know what I can with coding, I have more ideas. Although there is definitely more to extend on this project, I think it contains most of the elements I want to achieve in my pitch.
![](/Users/siluxu/Desktop/coding/DM-GY-6063-Creative-Coding-Spring-2019-Stearns.wiki/images/SXu-images/wk151)The place with red arrow is interactive 

I used to have resistance towards coding, but now I find it interesting and full of possibilities.  I am glad that this course take me into a whole new world. 

### 2.what I failed 
2. I want the person on the boat do a mirror rotating motion, but I didn’t find any build-in function to do that. I tried to put a mirror image (I mirror it in photoshop ahead) on top of the person while I mouse over, however I don’t know how to make the lower image disappear while I do that. So I gave up and simply did the rotating part lol.

2. Another attempt I failed was giving a scale up motion to the information image while it opening. Right now, when you mouse over the upper right label, the image with background information for this painting directly show up in the center. I used to want the info image to pop out from the label and scale up gradually to the center. I tried to use `sin()`, but that made the info image scale back and forth. Emmm I think I should try to write a function that add up the width and height of info image gradually. 

### 3.
It took me a long time to figure out how to make the sailing boat stop at the ending. I wrote a if statement `if(x2 - x) <= 1…` first, but `x2-x/sailtime` would become decimal in the end, and the boat would wondering(shaking) for a while in the ending area before it stopped. At last I add abs and changed x to pos.x, so the boat could stop immediately at the end.  

## MAY 7th-wk13
### 1.
I ask Cheyu why using for loop is not working for motion, and I understand the differnece. For loop only move the image to another position, and that create the trail of its step in a minute. However, we won’t be able to see the motion. 
![](images/SXu-images/wk131.png)


### 2.
I still have the problem of finding the right place to add things. For example, after I changed  
 `b1 = new Floating();     
  b1.type="boat";
 b1.pos = new PVector(posX[1], posY[1]);  
 b1.img=images[1];`
to

 `b1 = new Floating( posX[1], posY[1], "BOAT", images[1]);`
The random `st`(starttime) I gave to the sin is not working. At first, I tried to add ` float _st` to constructor, and then put `st` in b1 class parentheses. I tried putting `random(0,100)` directly in b1, and I finally see that is not the place for adding random variable…..finally solve that by adding `st` to sin or cos angle
`sin(st + angle);`





## APRIL 30th-wk12
### 1.
When I research for image distorting and traditional painting recreating, I find a interesting installation call “The Vast Land.” [http://thevastland.com/]() 
![](images/SXu-images/1508734991755678.jpg)


“The Vast Land” is originally painted during the Northern Song Dynasty by Wang Ximeng. Artist Cao Yuxi “repaints” with a live data and historical archive feed of Air Quality Index of Beijing in China. Based on Processing, Cao Yuxi adopted Beijing PM 2.5 air quality historical data in 2015 and 2016 as the new coordinate of the vertical axis of the pixel array, and “stretched” the picture to form a heart-breaking fault picture. The higher the PM2.5 value, the more distorted the picture is. The fine pavilions and small bridges in the original paintings are no longer clear – just like what we see in the haze.
![](images/SXu-images/NSQ3-fxwztru6628348.jpg)


### 2.
A weird thing happened! I clearly remember I save the file and even make a copy in my other folder（except the GitHub folder), but both of the files only contain the few lines that I loaded the image. Everything else I changed after is disappeared! And my computer goes wrong, showing every single file in my computer triple times. I fix that problem by restarting the computer, but the processing sketch doesn’t come back. The good news is I find most of the things in the file that Prof Philip saved. while, this accident teaches me to save carefully every time. 

### 3.
Last week I made the boat movement in a separate sketch that only load one image when I tried to make it happen in the draft sketch, I was surprised that it had a lot to modify actually. That separate sketch loads the image differently and some name is different. I think some times I am still confused by the names using, but everything becomes better.







## APRIL 23th-wk11
### 1.painting choosing
There are already people using after effect of flash to make moving paintings animation. For example, team lab has made several ones with Japanese painting. 
[https://vimeo.com/8432191]()

I notice that most of the moving painting is by moving the head or joint of people in the painting to make like they are moving. They do that by 3D modelling the 2D people sometimes. I feel like it is difficult and unnecessary to achieve that kind of precise movement in processing since processing can interactive functions that 3D modelling animation can’t make. 
[https://vimeo.com/219627322]()
![](images/SXu-images/wk111.png)


I choose a UKIYO-E (Woodblock print on paper）by one of the three famous Japanese printmakers Utagawa Hiroshige. The painting titles “Nihonbashi, Clearing After Snow, No. 1 in One Hundred Famous Views of Edo,” a collection of Brooklyn Museum. In the background, the perfect form of Mount Fuji, symbol of nature and the divine; at the right, Edo Castle, representing political power; and in the foreground, riverside scenes teeming with activity, emblematic of the common 

![](images/SXu-images/Nihonbashi-.png)

### 2.
With the help of professor Phillip and TA Cheyu, my final project starts to work on track. I cut the elements on the painting down and filled in the background. We used a array to load all the images and scale all of them in a percentage to fit the screen. My next step is to build maybe different class for the boats, people, and mountain. I think I should cut more background and make them move left and right, and also add music on each image. 


## APRIL 16th-wk10
### 1.
After trying things like alpha masks, filter, and sorting pixels row by row, I find that I don't really want the original image to be completely unable to recognize. At first, I try to make the pixel sorting, or changing brightness, in some specific area, such as making half of the image sorting. But then I think it will be more interesting to make it like a physical filter mask that you can put on, like a blurry filter to cover on the camera. 
![](images/SXu-images/wk101.png)

### 2.
In the beginning, the pixel was sorting form 0 to mouseX position. It was just like a physical mask that once my mouse moved to cover it, it cannot take down. This was a little boring since the interaction can be done in two seconds. Therefore, I made the pixel always update in another image, which was the original image, so once the mouse is moved away, we can still see the original image
![](images/SXu-images/wk102.png)
![](images/SXu-images/wk103.png)
 Also, the adding of sin made the sorting pixel moving like a wave, and then I add the filter and tint that made the clear image has a blurry dreamy effect.
![](images/SXu-images/00225.png)



## APRIL 9th-wk9
### 1.
I really like this painting "a Sunday afternoon on the island of La Grande Jatte" by Seurat. It led to a controversial debate about the pointillist technique at that time. I like the way pointillist technique sketch the contours of a vague yet meticulous way. You can’t see anything if you step too close, but every dots make sense and compose into a large picture together. I think the charm of pixel art is to take a step back and enjoy the overall effect. I am thinking to write a particular drawing style to reproduce some famous artwork in the past.  
![](images/SXu-images/default.jpg)

![](images/SXu-images/f4007deb-311a-460c-a879-1a480aa91954_car_7x5.gif)
pixel art animations by DIEGO SANCHES


### 2.
![](images/SXu-images/4196249502_75735c26c6_b.jpg)

![](images/SXu-images/4249374525_7eac5175e3_o.png)
Those images are made by the stippling algorithm artist robert Hodgin writes. The stippling algorithm changes the loaded image into dot patterns. 



[http://roberthodgin.com/stippling/]()

## APRIL 2th-wk8
### 1.
The process of doing this midterm project is more like painting than coding. I did the animation first and then finding the right sound. At first, I realized that it is not that easy to do animation in coding comparing to After Effect, and there is not much effect you can make. The final effect I imagined before was the animation happening for a while and then left a trail on the background. Then I found that for the animation to happen, I need to refresh the background every time or the the shape would leave every trail it makes while moving, but by doing that I cannot save the overall look of the painting. Thus, I decided to refresh the background only when the first key is pressed. 

![](images/SXu-images/wk82.png)
refresh background

![](images/SXu-images/wk83.png)
without refresh


It took me a lot of time testing out what animation effect I can add to the painting and make everything look harmonious. The colour combination was inspired by the film colour tone in Wes Anderson’s  The Grand Budapest Hotel.
![](images/SXu-images/wk81.png)

When I reached the fifth key, the whole picture became messy and distracting, since there were too much going on. Therefore I went back changing the scale of each animation, making a distinction between a major one and a minor one. 


### 2.
One of the weird problems I encountered was the key buttons change their place once I pressed them. This only happened when I pressed the key “S” and “D”. They dragged the whole key button level up, while, when I clicked other keys, the original key buttons showed up. It took me a long time to find out the problems was I used “rectMode(CENTER);”. The coordinate system was changed completely by this, so the buttons were drawn according to another coordinate system.

![](images/SXu-images/wk84.png)

Moreover, since I did not draw too many keys, I think using chords should be more easy to play with then single keys. The sound file I found online was either low quality or too short, so I played them in music software and export every single file.

![](images/SXu-images/wk85.png)



## March 12th-wk6
### 1.
![](images/SXu-images/wk61.png)

I suddenly have the idea that, instead of choosing from the real keyboard and drawing keyboard on screen, why don't we combined them? The user can choose either using physical keyboard or mouse sliding to create a sequence of sound. 

### 2.

I do some research on music simulator, and there is a lot going on already. One of the simulator call “sampulator” inspired me for its simplicity. It does not add a single sound like other ones. To help music beginner makes good music in a short time, some of the sounds that a single button generate actually contain a sequence of sound, a chord. It also adds human voice on the bottom line of keys. Maybe I can use some sound other than a single instrument one too! even nature sound!

![](images/SXu-images/wk62.png)
[http://sampulator.com/]()




## March 7th-Midterm project description
Experience:

My project idea is to create a keyboard that you can make sound music and visual music at the same time. When you press a key, it will generate a single sound and an animated shape showing on screen. I might use the piano’s sound. There are different shapes and animation connected to each key. The shapes will pop up randomly at every corner. I have not decided to relate to the real key on a computer keyboard or draw the keys as buttons on the screen. If they are on screen, I will choose “move the mouse above it to trigger it” instead of  “click on it.” since that might add more fluency on the playing. 

Concept:
 
I get the concept of this music visualization keyboard from my live performance class. Nowadays, visual complement displays in the background is common in music festivals or concerts. They usually vary dramatically in colours and shapes to match with the music, to provide the audience with another level of simulations. Those visual performances are usually made separately after the music is done. It takes a great time to match every visual component with the beat of the music. Therefore, I have this idea of making the visual component with the sound at the same time. The visual help with the music, adding a stronger feeling for the music. Or vice versa, you paint a painting with sound. 

Inspiration: 

-Our TA Che-Yu Wu has made an Acapella Jacket, and that inspires me too.
[https://wucheyu.monoame.com/#/project/-LY8vFeH5wplLL0raPWn]()

I think coding bring more possibilities for existing classic musical instruments. We can have more ways to bring in more elements and play with music.

-People in MIT made an project called “Andante,” in which they project little man walking on the keys to “play.”

[https://tangible.media.mit.edu/project/andante/]()





## March 5th-wk5
### 1.assignment
I see Rafael Rozendaal's "intotime" work, and that inspire me to do a art that you can click everywhere.I came from a south part where it is always warm, so recent weeks are the time that I see most of the snow in my life. 

![](images/SXu-images/giphy.gif
)

I decided to draw snow-like practicles on screen. Since this assignment was focus on button, I tried to add another button on the screen to change the snow particles or have other functions. However, I didn't find a way to keep both mousepressed function :"cliker everywhere to show snow" and "click a button area," not sure If we can do that. I found that p5js can directly add a "button" without defining that area. Wish I can do that lol.

Then, I switched from mousepressed to keypressed, and added color change to the snow. The snow looked like confetti from the sky in holiday event. However, some weird twinkle effect showed once the particle come, and I didn't find a solvent for that. 


### Lillian Schwartz
![](images/SXu-images/large_Schwartz_Screen_Shot_2018-09-20_at_6.59.29_PM.png)
Lillian Schwartz, Newtonian I, 1978

Lillian F. Schwartz is an American artist considered a pioneer of computer-mediated art.
In Newtonian I Lillian Schwartz draws upon mathematical systems to create the illusion of three-dimensional images. Schwartz was interested in the unpredictability of the macro language systems used to create these films, which generated unexpected forms by randomly selecting the areas and shapes into which they would grow.

Her other works are like the
1984 “THE MUSEUM OF MODERN ART” – 30 Sec.
[http://lillian.com/page/13/?author=0]()
She uses New pixel-editing techniques to extend the psychology of perception.



## February 26th-wk4
### 1. Inspiration

Since the first step of the assignment is trying to reproduce an artist’s style, the first artist who has a strong personal style that came to my mind is Andy Warhol. As a significant person in pop art, he is famous for creating screen-printing identical images many times, each has a slight difference. And he gives different colour combinations for the same image. All of his style characteristics seem to fit for computer art. 

![](images/SXu-images/165969.jpg)
[https://whitney.org/collection/works/3253]()

![](images/SXu-images/Coke_4-1353447993m.jpg)

### 2. Assignment

This week, after watching many tutorials and got the help from TA, I finally have some sense of the structure and logic of coding. 
A challenge I am facing is the learning pace is too fast for me. Not only I don't know how to use a new method but also I am not sure what can it do. 

To imitate Andy Warhol's style, my first idea was to put in an image and change the colour, hue, and etc. I liked the blue coke bottle piece I saw at the Whitney Museum, so I want to reproduce that.  Then I noticed that it was difficult to find the exact area of the bottle, so I decided to draw a bottle-like shape as a compromise. I wrote my drawing machine with a for loop to draw the image, but we need to use recursion. It can achieve the same function but the logic is different. That was the most challenage I faced. 

![](images/SXu-images/wk43.png)



## February 19th-wk3

### 1.Discovery

I went to The Forbidden City this summer and the museum is trying to do creative work base on traditional Chinese culture and cultural relic. One work they exhibited was a wall high of a touch screen that displays some famous porcelains existing in the museum right now.  

![](images/SXu-images/catchpic_a_a3_a33b2074429e12d521adc12379011a70.png)

People can get a close look at the details, turn them around, and make a combination of those porcelains. This artwork gives ordinary people a chance to closely interact with those valuable objects.

![](images/SXu-images/f44d30758a0c1b4801a530.jpg)

### 2.Assignment

This week I had a hard time finding what game I can do with my little coding experience. In the end, I did a snake game but I didn’t successfully draw a real snake and control its tail. Instead, I replaced the snake with the little ball I made the last time. One of the major challenage I met was how to make the ball detect the object (the food in snake game). After asking for help from others, I ended up bringing up the range that the ball detects things, so the object is easier to be detected. Another challenge I didn’t manage to solve is to actually end the game. I think I might need to add another “if” condition. 

![](images/SXu-images/wk32.png)



## February 12th-wk2

### 1.Discovery
I went to see Whitney Museum this week and it opened a new "programing art" exhibition. One of the art installations, called Conserving Nam June Paik’s Fin de Siècle II, 1989, was really eye-catching.  

![](images/SXu-images/IMG_7880.jpg)

It consist of a lot of small and large TV, and they together becomes a huge screen. In the middle part, it often works together to show a large image, and the little ones aside shows a smaller version of the image of other image. I stood there for a really long time and I did see any recurring image. I am not sure the images that is chosen in the middle are a random decides or pre-arrange. I like video art and I hope I could understand the behind method of this piece through the class getting deeper. 

### 2.Challenge yourself
Before this class, I can’t really separate coding with software that already exists. Now I know that those convenient software tools are constructed by coding too. While I learn to draw a picture with programming by drawing each line one by one, I miss drawing software like photoshop and illustrator so much. Therefore, I am curious that how can we make a button that does not just generate something, but also can let the user do something else on that base? Like a drawing pen, when the user clicks the pen button, he can draw with the pen. Basically, you link a function to a button. I hope I can learn that someday and make my own software!



## February 5th-wk1
### About me

Hi! I am Silu Xu. I lived in Shenzhen, China for the past 18 years, and I had my undergrad in UCSD for four years. I studied communication and film study, so my works include visual arts, documentary, journalism. I have no CS background and my media work are mostly one-way communication. Therefore, I am interested in how coding can make interaction and enable more possibility of media. 

One of the projects I love is the Penguins Mirror.
[https://vimeo.com/129674054]()

The Penguins Mirror is an interactive mirror constructed with 450 stuffed penguins atop rotating motors. The artist Daniel Rozin also makes several similar rotating interactive installation like fur mirror, wooden mirror. I find really interesting that coding change the way a mirror can be. 

![](images/SXu-images/wk11.png)


### Inspiration
Since I am interested in films and I have studied films before, I spend most of my leisure time on films. I have inspired by lots of films, which I am not just talking about film settings or plots, but also any elements. I tried to combine lots of film elements in my work. Also, I am fascinated about traditional culture, especially Chinese and Japanese culture. I like to recreate old things or put in traditional components in my work. When I am doing a project, I talk to my friends and go to the museum too. 

The idea of Impressionism extend my vision a lot. It makes me understand the magic and charming of changing, distorting, and recreating the original exact things, and also the different hamlets vary in each person’s eyes. 
