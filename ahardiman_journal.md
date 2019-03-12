# Berta's Creative Coding Journal

##Midterm Ideas Update (Week 7) Tuesday, March 12th, 2019

I went to the Armory Show this past weekend to get inspired by the arts showcased there. Although I did see some impressive digital art, I was particularly fascinated by this artwork by a creative coder Tim Rodenbroeker. I stumbled upon this concept called ["Programming Posters"](https://vimeo.com/305336392) and I am thinking that this is what I want to do for the midterms. 

![](images/ahardiman_images/tim1.jpg)
![](images/ahardiman_images/tim2.jpg)
![](images/ahardiman_images/tim3.jpg)

For the midterms, I decided to make a programming poster inspired by Tim Rodenbroeker creations. I like digital design and I want to explore creating interactive visual designs through code. In order to do this, I need to look at how the artist use code to make interactive images on the digital poster. The artist uses Processing to create the posters and so I'm going to explore how to integrate the interactive aspect to it to my own. In addition to Processing, the artist also uses TouchOSC, which is described as "a simple application for any platform that sends floating-point-values to any Processing-application." I'm not sure how to use this program yet so I need to explore what it adds to the poster. 

Research Plan:
<br>
1. Research the code and test it out <br>
2. Research about TouchOSC and test it out <br>
3. Reiterate <br>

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


## Tuesday February 19th, 2019 (Week 4)

This past week I have been preoccupied with catching up schoolwork, especially for my coding class (as I am fully aware that I am probably very behind compared to my classmates). During the class last week, we learned about arrays, loops and more functions. Although I have some grasp on what arrays are for (i.e. lists), I still haven't figured out how to use them in context of my game. 

Buuuut, on a good note, ヾ(´▽｀;)ゝ I know how to make shapes, move, mouseclicked and released function, as well as some boolean expressions. Yay for me! (so proud of myself for making shapes move I kid you not) Oh, surprisingly, the textbook by Daniel Shiffman helps a lot. 
 
I'm still figuring out how to complete my game with regenerating shapes (visibility), integrating arrays function to the game, and leveling up. 
Σ(-᷅_-᷄๑)

##Tuesday February 5th, 2019 (Week 2)

My house was... bad. Let's not sugarcoat it–which means I need to spare more time for this class this week. It was very overachieving of me to sign up for 4 classes and grad colloquium this semester. I thought I would have handled it better but I definitely need to revise my study schedule and spend more time on learning processing. 

I might need to contact my friend to explain to me as if I'm a 10-year-old because I have no idea what is explained to me in class.  


##Tuesday January 29th, 2019 (Week 1)


Hello World!

I got my first taste of GitHub tonight. From first glance, it looks highly complicated and intimidating. Also because I know the hub is built for programmers–sort of like the Behance for codes. But here I am, finally taking Coding class that I dreaded for so long. Don't get me wrong, I think programmers/coders (what's the difference here someone please explain to me) are so cool and I assume a lot of them are really smart people–but maybe I just don't have the same passion as them? Maybe this class will change that. We'll see.

The program that we are learning for this class is Processing. I.. forgot what I learned from HTML and CSS, though I don't think it'll be helpful for this program. So.. For next week, we are supposed to draw a house with code. For someone with a modicum of experience or logic with the program, this might be super easy. Well, I'm dead.







