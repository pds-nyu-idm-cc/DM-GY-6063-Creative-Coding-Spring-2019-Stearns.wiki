# James's Creative Coding Journal

## May 12
### Final Project almost completed
Happy mother's day.

I am making the changes that I said I would do.

As advised by Phillip, I added a `boolean[] modes;` in my main tab and establish the array size with `int qtyModes;`

I got 6 modes, including the Dr. Strange easter egg, so my `qtyModes = 6;`

For the switch, a seperate function is added, triggered by key press and it will turn each mode on and off: 

```
void keyPressed() {
  switch(key) {
  case'0':
    modes[0] = !modes[0];
    break;
  case'1':
    modes[1] = !modes[1];
    break;
  case'2':
    modes[2] = !modes[2];
    break;
  case'3':
    modes[3] = !modes[3];
    break;
  case'4':
    modes[4] = !modes[4];
    break;
  case'5':
    modes[5] = !modes[5];
    break;
  default:
    println("Mode not available yet!");
    break;
  }
}
```

Then in the draw loop, these if statements are added:

```
  if (modes[0]) strange();
  if (modes[1]) rotating_circles();
  if (modes[2]) rotating_freq();
  if (modes[3]) rotating_freq2();
  if (modes[4]) particles();
  if (modes[5]) freq();
```

Essentially, these are just drawing different modes from the array and see if they are on. If they are, it will display. And they won't be distrubed if other modes are being turned on and off. 

_About my Concerns:_

Turns out, the global variables are fine because I barely change them. They are more like a reference then actually variables. I already put the ones that needed to be changed in local. YAY me!

Now, the second concern has come up quite usually, and I am trying to establish the colorMode, strokeWeight, fill, etc. at the begining of each mode. I did put each mode in a different tab which healped a lot. I think it is a good habit.

I do need to replace each of the `background();` into a shape with a very low alpha. This way, a tthe same time it cleans out the trails of the current mode, it won't block the previous mode.

These modes are just layering on top of each other, so I needed to be careful of not blocking the bottom ones.

Please feel free to copy my project and use it with a song you like. The instruction of switching songs is commented on the file.

P.S. Thank you Jude for saving a copy of my project. I accidentally broke my newly edited code and almost ruined the whole project. Thankfully, Jude made a copy to play with and saved my life!


It has been a wonderful semester before graduation. I appreciate Phillip's time and efforts and our peer's support. 

Wish everyone all the best!



## May 8
### Final Project improvements
I reflected upon Phillip's suggestion and changed the `if-then` into a switch using `key` as its switch.

Here is a comparison of my original code and the updated version.

original:

```
if (key == '1') {
  rotating_circles();
} else if (key == '2') {
  rotating_freq();
} else if (key == '3') {
  rotating_freq2();
} else if (key == '4') {
  particles();
} else if (key == '0') {
  strange();
} else {
  freq();
  }


```


updated version:

```
switch(key){
	case '0':
	strange();
	break;
	case '1':
	rotating_circles();
	break;
	case '2':
	rotating_freq();
	break;
	case '3':
	rotating_freq2();
	break;
	case '4':
	particles();
	break;
	default:
	freq();
	break;
}
```

It seems that in this case, the swtich is faster to use, but functionally, they have very little differences. I would argue that the `if-then` is more intuitive especially for me who is new to java.

However, it is definitely worth changing given that I am attempting to change from alternating trought different displays to turning them on and off by toggling the number key. 


I am concern about two things: 

1. the global variables I am using in multiple screens might be changed in one screen but are not supposed to change in the other ones
2. the different colormodes, stroke values, fill colors might interfere each other when I turn on more than one screen at a time.

My purposed solutions:

1. I might need to declare local variables instead of using global ones.
2. I might need to establish these values at the begining of each screen.
 

## May 6
### Final Project is getting into shape
It is excited to know that my Final Project is comming into reality. Although I could not fulfill my ambitious goals as I mentioned during the pitch deck, I did accomplish my more practicle goals which are:

* changing sizes with beat detection 
* visualizing FFT
* switching screens on-the-fly

It would be really nice to have a GUI that allows user to change some of the features, parameters, and assign values to different variables. So going forward, I will try making more on-the-fly controls.

Now, I could not incorporate minim, because I could not figure out how to getInputStream on minim. There is a function like that but the reference site does not specify on how to connect the input stream with the hardware (is there a driver or something?)

If I could figure that out, I will be able to test the real-time sampling. However, I don't think my laptop will have enough computing power to do both real-time sampling and visualization without a glitch, not to mention it needs to run SonicPi at the same time, which also hogs power from the cpu for looping, adding effects, and playing back samples.

I am thinking about using another laptop as the sound input, so my laptop can focusing on visualization. I am not sure if I will be able to make this happen in a week, though.

## May 4

### May the Forth be with you

Happy Star Wars day. I have never seen this franchise so I'm not gonna talk anymore about it.

### Updates on the Cropping utility

I think I figured out why the picture utility did not work (see journal below). It looks like the whole loop will only save the photo once the for loop is finished. Because of that, my approach might not even work because I rely on it saving the picture every time it goes through the loop.

I should go for another approach. The only one I could think of is to PImage the specific parts of the original image 9 times and then save the individual PImage. I wonder if that would work. I will probably finish that after the final project is done.

### Updates on the final project

I admit that my goal for the final project is too ambitious. I might not be able to make the image manipulation part work because 1) I am not 100% confident in image manipulation (especially after failing the image utility), and 2) live video feed is very hard to capture (takes a lot of computing power that I probably dont have).

So, I focus on fulfilling my original humble goal of making the program work with several different modes. If I have time, I will try incorporating live sound to it. I don't think it is going to be very hard since minim already has the feature of sampling from the computer inputs. I just need to figure out whether the command for beat detecting and FFT of live audio and .mp3 files are different or not.





## April 30
### A fun picture cropping utility

I've seen a lot of instagram post like this:
![alt text](http://files.toodaylab.com/2015/05/w_issueone_20150531160333_00.jpg)

Granted that there are a lot of utilities out there for us to do this, but I think it would be cool to do it in processing using PImage.

I am going to make a utility which split a picture into 9 parts. I think I got the code figured out but it does not seem to work. It will only save the last frame while I wanted it to save 9 pics. Please give me some comment.

in `setup();`, I set the canvas resizable, because the idea is to save the screen while I move the picture around.

```
  surface.setResizable(true);
  surface.setSize(img.width/3, img.height/3);
```

in the `draw();`, I put two for loops each iterate through the x and y coordinate 3 times (0,1,2), and I map them so the x and y value can represent the full length of the x, y value of the picture.

Here is the code (please download my whole folder to execute so that you can see my picture):

```
PImage img;
float _x, _y;

void setup (){
  size(100,100); //default size, resize later when pic is imported
  frameRate(0.001);
  surface.setResizable(true);
  img = loadImage("puppy.jpg");
  surface.setSize(img.width/3, img.height/3);
  noLoop();
}

void draw() {
  for (int y=0; y<3; y++) {
    for (int x=0; x<3; x++) {
      _y=map(y,0,3,0,img.height);
      _x=map(x,0,3,0,img.width);
      image(img, -_x, -_y);
      println("x: "+_x);
      println("y: "+_y);
      
      saveFrame("cropped-###.png");
    }
  }
  
}
```

From `Println();` we can see that I got the correct x, y coordinates, and it did have 9 groups of x and ys, but why does the `saveImage();` only save the last frame? Please contact me if you know the answer.


## April 25
### Making Glitch Art with Sonification
In researching on Daniel Temkin, I came across his Glitchometry--a series or glitch art he makes using audio manipulation on images. I happened to have the tools he used, which I believe is Adobe Audition. So I decided to give it a try.

I imitated Temkin's Glitchometry stripes, because a mentioned by himself, stripes are subtle enough to see the alteration to the images.

I created a black/white stripe image using processing:

* here is how it looks like: 

![alt text](images/jzhong_images/glitchology.bmp)

* and here is the code I used:

```
void setup (){
  size (200,200);
  background(0);
  noLoop();
}

void draw (){
  stroke(255);
  strokeWeight(20);
  for(float i = 0; i < 6; i++) {
    float o = map(i,0,5,0,width);
    println(i);println(o);
    
    line(o,0,o,height);
  }
  saveFrame("pic-###.bmp");
}
```

Now, I input the `.bmp` file into Adobe Audition:

![audition 1](images/jzhong_images/audition1.png)<br>
This is how the image above looks like in waveform--with 48000hz sample rate and some import setting tweaking, of course.

After applying some effects (I use echo here):

![audition 2](images/jzhong_images/audition2.png)<br>
After applying an echo effet


It is note-worthy that:

* Image files needs to be imported as `raw files`
* `.jpg` would not work
* it should support `.bmp`, `.tiff`, and a some other formats of images, but in my experience `.bmp` works the best
* failure rate is pretty high; the more you manipulate the waveform, the more likely the image file will be broken
* for example, I tried some delays and reverbs, all of my attempts failed--some heavier echos also failed, so this needs a lot of experimentation.


AND here are some of the successful ones I've done:

1. ![alt text](images/jzhong_images/pic-001.bmp) 
2. ![alt text](images/jzhong_images/pic-002.bmp)
3. ![alt text](images/jzhong_images/pic-003.bmp)<br>

Please give it a try and use more effects than I did. I will elaborate this more during my research presentation.

 

## April 23
### Update on Final Project
The final project is due about three weeks from now. However, I have not actually started it yet. The reason is that I wanted to figure out all the "tools" I would need before I start--which I believe I did.

I went to the TA yesterday to go over `Class`, `ArrayList`, `for () loop`, `PVector`, etc.

I made a scketch in processing and played around with the said concepts. 

* This is a new trick.<br>We can simply new another PVector to give the movement a direction:

in the draw function:

```
PVector delta = p.pos.copy().sub(new PVector(mouseX,mouseY));
    if (!mousePressed) {
      delta.mult(-1);
    }
    delta.normalize();
    delta.mult(0.1);
    p.vel.add(delta);
```

* While using ArrayList, you can simply add any number of entities to the ArrayList without specifying it first. So I just put this in setup(): `particles = new ArrayList<Particle>();`
This way the number of particles will change according to the for loop:

```
for (int i=0; i<50; i++) {
    particles.add(new Particle(
      new PVector(random(width), random(height)), 
      new PVector(random(-2, 2), random(-2, 2))
      )
      );
  }
```

Here is the whole program:

```
Particle p1, p2;
ArrayList<Particle> particles;
void setup() {
  size(1000, 1000);
  particles = new ArrayList<Particle>();

  p1 = new Particle(new PVector(100, 100), new PVector(1, 1));
  p2 = new Particle(new PVector(900, 900), new PVector(-1, -1));
  //particles.add(p1);
  //particles.add(p2);
  //particles.add(new Particle(new PVector(500,500), new PVector(-2,-2)));

  for (int i=0; i<50; i++) {
    particles.add(new Particle(
      new PVector(random(width), random(height)), 
      new PVector(random(-2, 2), random(-2, 2))
      )
      );
  }
}

void draw() {
  //background(0);
  fill(0,10);
  rect(0,0,width,height);
  if (mousePressed) {

    particles.add(new Particle(
      new PVector(mouseX, mouseY), 
      new PVector(random(-2, 2), random(-2, 2))
      )
      );
  }
  for (Particle p : particles) {
    
    PVector delta = p.pos.copy().sub(new PVector(mouseX,mouseY));
    if (!mousePressed) {
      delta.mult(-1);
    }
    delta.normalize();
    delta.mult(0.1);
    p.vel.add(delta);
    
    p.update();
    p.draw();
  }
}

class Particle {
  float x, y;
  PVector pos,vel,acc;
  float r;
  color c;
  
  Particle(PVector _p, PVector _v) {
    pos = _p;
    vel = _v;
    acc = new PVector(0,0);
    r = random(10,50);
    c = color(random(255),random(255),random(255));
  }
  void update(){
    vel.add(acc);
    pos.add(vel);
    //vel.add(new PVector(sin(frameCount/10.),sin(frameCount/10.)));
    vel.mult(0.99);
    if (pos.x<0 || pos.x>width){
      vel.x=-vel.x;
    }
    if (pos.y<0 || pos.y>height){
      vel.y=-vel.y;
      pos.y=height;
    }
  }
  void draw() {
    fill(c);
    noStroke();
    ellipse(pos.x, pos.y, r, r);
  }
}
```

Next step, I will start altering my midterm project into class. During the process, I will alter my graphic designs and make the program more suitable for either a keyboard control or a GUI. After that, I will use minim's `audioIn()` to get a live input from my computer. I will probably need to plug my audio interface in and patch the I/O so the computer can listen to its own sound. Alternatively, I can fire up my old laptop and do SonicPi there. So I'll make a 2-computer setup--which is also pretty cool.
  

## April 19th
### Today I learned about Mapping 
I highyl recommend going to one of the study session with Che-Yu. I went on Friday and I felt that I learned a lot. We went over some basic functions and commends, and Che-Yu used openProcessing instead of Processing. OpenProcessing is very handy when you want to check on your sketch very quickly, but I like Processing's debugging which is more visualized.

Anyways, one new thing I learned was the map(); commend. Che-Yu recommended using it in a for loop. For example, when you use `for (int i=0, i < 5; i++);`, we are used to making the `int i` go like: 1,2,3,4. But when we need to put i in the for loop, sometimes it requires larger numbers, especially when we use it as pixels. Here is where `map();` comes in handy.

I tried using it with array:

```
for(int i = 0; i<count; I++) {
	rs[i]=map(i,0,count-1,50,100);
	}
```
What `map();` does in this example is that it takes the int i from 0 to count

## April 11
### Thoughts after Round Table
I think the final project idea has been too ambitious.

Now, I decided to focus on the more achievable goals:

- enable beat listener class as an improvement of MidTerm project
- create some sort of UI: either graphic or just key presses - so that user can be creative
- accomplish the moving particles/circles with Class, which I was not able to do in the Mid-Term.

I would only start incorporating SonicPi and sample livesound when I am comfortable and satisfied with the project fulfilling the goals above. And I believe these goals are fundamental for incorporating livesound as well as graphic manipulation.

Speaking of graphic manipulation, I don't think I am going to try that because it needs a lot of power and it also requires another library. I am only scratching the surface of the current one: Minim. I figured I should only start using the other ones after I am comfortable with this one.

## April 9

### Round Table + Final project idea
For the final project, I am making a live visual design tool based on the audio visualizer I made for the MidTerm. As a musician and an employee of an event venue, I realized that a lot of indie artists and bands have limited resources. Spending all their time and efforts on making their music good, they would not be able to make their visuals. My product (name still pending) allows the musicians to create live graphics using their music. With a few changes in the codes, they will be able to design a background visual display to compensate their music.

The applications of this tool will not be limited to background graphics in live music performances. It can be used to automate light settings, creating mood/atmosphere in cafes and bars, or even homes with smart appliances. 

To transform from my mid-term project to the final, I will need to redesign the program as a utility instead of a piece of art. I am going to make the graphics more subtle so that they will be more suited as background visuals. I am going to add more patterns/screens, as well as  interactive controls, so that the users can switch back and forth and tweak settings on-the-fly. And lastly, althought I haven't had an idea how should I approch this, I plan to make the program live music compatible. Currently, it only support audio file which can be imported, opened, and analyzed before executing it. But if I would be successful with this creation, I will make it compatible with programs such as the Sonic Pi, or even LiveStage.

I got the inspiration from last weeks research presentation, in which the programmers DJ'ed and coded graphics at the same time. I am essentially making a more approachable version of it and will only require a little coding (or no coding) techniques.

## April 3
### forgot about the beat listener class
I didn't realize until I presented my midterm in class that I did not put a beat listener class in my project.

I was imitating the example and realized that I could not use the beatLister class. I was confused for whole week thinking that it should be included in minim's library, since it was in the example. I think my brain just selectively skipped the Class function underneath the variables because I usually put it in another tab.

Here is what need to be added into my mid term project:

```
class BeatListener implements AudioListener {
  private BeatDetect beat;
  private AudioPlayer source;
  
  BeatListener(BeatDetect beat, AudioPlayer source) {
    this.source = source;
    this.source.addListener(this);
    this.beat = beat;
  }
  
  void samples (float[] samps) {
    beat.detect(source.mix);
  }
  
  void samples (float[] sampsL, float[] sampsR) {
    beat.detect(source.mix);
  }

}
```

Essentially, this class just combined beat detector, which is included in the library already, with the AudioListener, which I don't know what for. It is interesting to see how two objects in libraries can be combined to make a new object. 

I will definitely look closer next time when I use a new library.


## April 2

### Complete project
I managed to incorporate three patterns in my project, and let it run without the `backtground(0)` so when the song is over there will ba an image created using the song's data.

### Unable to use Class
I tried to translate the code from a for loop to a more object based structure, but it didn't work. I am going to use the old `for loop` just for the demonstration. And I will probably add some more feature to the code.

I used array to create class for my 30 circles:

```
int qtyCircles = 30;
Circle[] circles = new Circle[ qtyCircles ];

void setup () {
//circle array
  for (int i = 0; i < circles.length; i++) {
    circles[i] = new Circle(random(width), freq, beat);
  }
}

void draw () {
	for (int i = 0; i < circles.length; i++) {
		for (int n = 0; n < fftLin.specSize(); n+=50) {
   		freq = fftLin.getBand(n)+height/2;
   		circles[i].display();
   }
   
   
   //circles[i].display();
   if (detector.isOnset()) {
   		circles[i].animation();
   		}
   }
}


```
I have two problems: <br>

First, I have not yet figure out the map to calculate what band should I get for each frequency. <br>

* The `for loop` in the reference code uses the `.specSize()` as it's parameter to set the times that it will loop. At the same time, it also uses the index as a full frequency spectrum indicator that brings out the band that the program needs to visualize.

* this means that when I translate it into a code-base object, I have to seperate them, as you can see my attempt at:

	```
	for (int i = 0; i < circles.length; i++) {
	   for (int n = 0; n < fftLin.specSize(); n+=50) {
	   freq = fftLin.getBand(n)+height/2;
	   circles[i].display();
	   }
	``` 
which obviously did not work. <br>
I need to calculate the math to make it work and did not have time for that because I overestimated my math skills


Second, the `circles.animation` function requires way more complicated coding than I expected.

* I treated it as the easing part that we used in one of the class challenges, and my logic is that every time Minim detects a beat, it will make it bigger by 5 pixels in radius. I think what I had mistaken was the visualizer changes every frame while easing require several frames to work.

I will go to one of the TA hours to seek help on topics such as ArrayList, Objects, etc.

## Mar 30

### beat listener not working

It might have been because of the new update, I cannot use the beat listener object shown in the example:

`BeatListener  bl;` 

It might have been removed from the library and there should be another way to get it back. 

![alt text](images/jzhong_images/screenshot bl.png)

I followed two different examples, though, which might have contradicted with each other.

I don't think I will have the time to figure it out because I still need to get to the Class object for my moving particles. Right now I am stuck with the `for()` loop, which actually works, but I wanted to include Class because we learned about it. I might need to go to the TA for help.

### Getting it ready

This week I have been working on the visualization project and it is going well. I decided to use minim to extract a `beat` parameter, which will then be assigned to the y-coordinate of my shapes.


## March 26
### Update on Midterm Project!

Ok I admit that I didn't update the Journal like I'm supposed to. So here is all the updates for this and last week.

I said I am making a point of sale machine, but I figure it is more of a UI design rather than a creative art project. Therefore, I am going for my second idea - audio visualization.

Last semester, I made a song with two friends of mine: [Jonathan Philip (J.P.) - Sa Ka Fête](https://youtu.be/VirrP0oWn-g). Although my friends worte and performed this song, I recorded, edited, and mixed it all by myself. And I realized the Minim library, which has a frequency analyzation feature. So, I am going to sample some data from the song, and try to use the data to compose some images.

I started by exploring the FFT functioon of Minim. I started by transforming the lines of the frequency analyzation example into circles. This process took almost a week, because I had to look into differen examples to learn what different commands do. I managed to make differen kinds of circular representation of the frequency response map, and I was able to limit the numbers of the circles (otherwize I would just be making hundreds of circles overlaping on each other).

The next step is to make the data extracting more controlable. For now, the FFT is reading data every frame. I would like it to get data and update my shapes about once per second. I am thinking about using Class to create 30 circles (or any other shapes). I still need to figure out how to manage the objects so that they read the data when I want it to. So this is what I am trying. After I manage to get that, I should be able to start designing the image I want to make.

I would also see if I can get another set of data with Minim. For now I only get the frequency and amplitude. With another set of data, I can assign it to another parameter. For example, I am currently using frequency as the x axis, and amplitude for the radius. With another data set, I can get the music to control the y axis, too.

Feel free to explore my project in the student_work folder.

## March 18
### Midterm Project Ideas
I am inspired by Iris' ideas, and I also want to make moving particles. However, I want my particles to move according to something. I think it would be interesting to sample data from a picture or sound, which are not usually seen as numbers, and channel them in actively changing data sets. Then I can use this data set to create moving particles which will then draw something.

I am leaning into sound files because I have a music background and I've made some music myself. I understand the relationship between time and vibration in music, and I believe they are very suitable data for dynamic data sets.

At the same time, there are some libraries/gadgets available for Processing which are made for analyzing audio. What I need to do is just to learn how they function and sample the data I want from them. Incorporating what we have learned in class, e.g. for loops, objects, movements, I believe I can make something excited.

I will come back to this after spring break. I wish everybody a wonderful and relaxing spring break!

## March 12th

### Found an old Netscape digital art
[Olia Lialina - My Boyfriend Came Back from the War (1996)](https://anthology.rhizome.org/my-boyfriend-came-back-from-the-war)

Apparently, Lialina is using HTML when she coded this in 1996.
What will it be if Lialina is doing it today? Using processing or javaScript?

### Mid-Term Project Update
It is still on an ideation stage, but especially after reading Phillip's comment, I decide to alter my direction slightly. 

The culture of tipping isn't really suitable for a point-of-sale machine to explore. Tipping is only one of the steps people encounter when they are operating a point-of-sale machine. Therefore, I am shifting my focus on the mechanism of the machine and the frustrations that people encounter when they operate it.

I am currently sketching out the concept and seeking inspiration from the process. It really does not have to be a POS machine; I think a shopping portal would be more appropriate for this digital era in which we live.

## March 10th
### Mid-Term Project Ideas

As I mentioned in class, I am intended to make a point-of-sale machine, inspired by my recent encounter with people from software companies such as the _Menusifu_ and _Square_. 

I made a _Coffee Shop_ program in my undergrad Intro to Java class, but instead of the `void draw()` function, we `println()` everything -- welcome prompts, menu selections, the receipt showing individual prices, total cost, as well as the tax. When the user selects the item to purchase, they need to input the exact number representing the items they wanted to purchase. For example, if the screen prompt `1. Ice Coffee`, the user would need to type in exactly the numeric number `1` when the system asks for it. This mechanism is not only slow, but also redundant, and the user interface is merely text-based on a blank screen; there is no customization available to the user interface.

In this project, I will rewrite the coffee shop project and add a tip feature to it. As an international student in the US, I was always confused in the custom of tipping. They said it was a tradition and it has been a tradition for a while, but at the end of each meal, people still pull out calculators in order to figure out the exact amount they need to tip. Another argument is that tipping reflects the performances of the waiters, and therefore, they will improve their services to earn more tip. But if there is already an amount of tip, say 15%, as standard, then does it really matter for the waiters to provide anything other than a merely acceptable service? If so, then why don't employers simply add the amount of tip to the waiters' payslip and save the hassle?

I would like to address this issue in my project. I have not figured out how, though. This is my current ideas of the project.

## March, 8th
### Update on the Easing Issue 

**_the Problem_**<br>
I presented the easing issue in class on Tuesday. I cound not figure out why my easing process only execute the first frame. It turned out that I put the **if-then** statement, which included the `.choose` class function, in the `mouseClicked();` function to randomize the selection of one of five buttons.

**_What I've learned:_**<br>
Since Easing is a process, much alike the bouncy movement in previous projects, it requires constantly refreshing of the screen for the movement process to be presented. The `mouseClicked();` function, on the other hand, only happens at the moment (or at the frame) when mouse is clicked; it is not a moment. Therefore, by putting the easing process there, it will only turn out with the first frame of the process.

**_the Solution_**<br>
Refering back to the bouncy ball project again, the movement process happens in the `void draw()` function. <br>e.g.:

```
void draw() {
	background(0); //this is refreshing background every frame
	noStroke();
	circle(width/2, height/2, 50);
	x++;y++;//here, movement is in the draw function
}
```
Therefore, I put the `if then` statement which includes the `b1.choose` function in class Button inside of the draw function, but left `int rand=int(random(5));` in the `mouseClicked();` function. So that now when the mouse is clicked, the randomization will still happen but the `if-then` statement will test which number is selected to execute the process.

Here is my example:

```
void draw() {
  background (198);
	//b1 - b2.display are all just displaying the buttons
  b1.display();
  b2.display();
  b3.display();
  b4.display();
  b5.display();

  displayText();
  
  movement(); //this function includes the if-then statement
  
  reset();
  
}

void mouseClicked() {
  rand = int(random(5));//randomization happens here
  keyPress = false;//this is for my newly added reset function
}
```

**_final thoughts_**<br> This is my first object-oriented coding project that I used ``class``right at the begining. Learned a lot in this project, especially about how processing/java handles frames and their flow of code executions. It takes some getting used to for me to transfer my thought from the regular top to bottom coding to object-oriented, but I'm glad that we made this change.

## March, 5th
### A New Version of gitHub!!!!

Apparently, gitHub pushed an update on its desktop app. Let's see if it will improve our journal wiki situation.


## February, 26th


### Assignment 3 first attempt

I was planning to duplicate this wall drawing on Processing:

![wallDrawing](https://massmoca.org/wp-content/uploads/2015/12/1260-1.jpg)<br> [Link to Original Website] (https://massmoca.org/event/walldrawing1260/)

I was able to imitate the change of color from the outside of the square to the middle where the color graduately turned white, but couldn't figure out the math to do the middle half.

I used a forLoop, but couldn't figure out the reverse.

```
for (float x = 100, a = 300, c = 0, m = 1; c<225; x++, a-=2, m+=5) {
    c=abs(m);
    stroke(c);
    strokeWeight(2);
    rect(x, x, a, a, 30);
    //c=(c-m); 
    println("color: "+c);
    println("a = "+a);
  }
```
* the reason I have both m and c value is because I was trying to use a "c=m^2"`c=sq(m)`function, so that the change of the color is not linear.
  
  

## February, 24th
### Mural

I was wondering if we can recreate murals on processing. First of all, most of the murals include shapes and patterns on a flat surface, which suits the condition we have on processing. At the same time, murals tend to express some sort of opinions or statements, and with digital tools, we can make the shapes and patterns dynamic. 

Here is one of them: [Mural at 80 Flatbush] (http://downtownbrooklyn.com/news/2017/mural-at-80-flatbush).

<br>
![closeup picture 1](http://s3.amazonaws.com/downtown-brooklyn/imgr/mural-blog.jpg)
**Here is a close-up of this Mural at 80 Flatbush.**

[![Alt text](https://img.youtube.com/vi/9B7zU-yyLAk/0.jpg)](https://youtu.be/9B7zU-yyLAk?t=7744) 

![mid distance](https://static1.squarespace.com/static/5a5d06af1f318da064198bb9/t/5acf8109352f53c9cae192d1/1523548559962/IMG_E2617.JPG)
**and here is what it looks like when you are nearby.**

![pano](https://newyorkyimby.com/wp-content/uploads/2017/11/80-Flatbush-November-2-1024x569.jpg)
**and last but not least, this is what it looks like in whole**

####**The Story** 
Briefly, the story behind the mural is that a developer bought the complex at 80 Flatbush and planned to build another high-rise apartment/business building over it. The construction was approved by the zoning office in 2017, but the residents at this area see this as another act of gentrification. <br>
At 80 Flatbush Av, Fort-Greene, downtown Brooklyn, and the Boerum Hill area border. These three areas are considered highly gentrified and are filled with high-rise luxury residential, commercial, and mixed-use buildings. <br>
But the community has another concern against 80 Flatbush av's construction. On the other side of Flatbush Avenue, sits a small garden named [Rockwell Place Bears Community Garden](https://goo.gl/maps/1s5VYReg1dk). Once the building rises up on the West side of the garden, it will block 50% of the sun time from the garden. Without enough sunshine, the plants in the garden would not survive. <br>

####**Challenges**
This mural consists of only white and black color, and the patterns are all drawn on a black surface with white paint. So to represent its color is fairly easy. However, it is up to us to interpret how hand-drawn patterns to appear on our digital adoption. Do we want it to be exactly like the mural, or do we make it look like a digital work? <br>
For example, it is harder for us to make a perfect circle by hand, but for the computer, it is harder to make it imperfect. So when we try to adopt these artworks, whether do we imitate the imperfection made by human or not will be a question to figure out before we even start.

I will probably not do this in _Assignment 4_ but if anyone is willing to give a try, please do.



## February, 12nd 
### War Fan by Effy Fan

`Watch the video; Video starts at 2:09:00` 

[![Alt text](https://img.youtube.com/vi/9B7zU-yyLAk/0.jpg)](https://youtu.be/9B7zU-yyLAk?t=7744) 

This is a project done by Effy from NYU's ITP program. 

The name of the project is "War Fan." 

As for how I understand it, she designs it as a musical instrument. When the player moves or opens/closes the "fan" in certain directions, it will trigger the gyroscope to send a signal which will become a midi signal. Effy used MacMSP and some sort of coding to communicate with the gyroscope on the "Fan".

I can contact Effy for her original code or her complete program is anyone is interested in studying it.

---

### Challenges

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

---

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