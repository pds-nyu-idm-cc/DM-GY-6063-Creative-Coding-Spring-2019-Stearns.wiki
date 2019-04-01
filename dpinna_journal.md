## Friday 29 March

Work in progress:

The rotate mode has only the option to change between degrees and radians. There's no rotate(CENTER) mode to specify from where to calculate the rotation.
I am happily surprised to find out that p5js supports obj files. Unfortunately, the initial setup has to be made with translate and rotate X, Y, Z functions. Again, on a negative note, texture images applied to an obj file do not behave predictably. An obj file downloaded from poly.google.com with its texture file doesn't load and visualize as expected on p5js.  


## Tuesday 26 March

BOSE AR workshop.
On Tuesday, I was invited to participate in a small workshop in collaboration with the NYU Game Center. The studio was set to allow us to play-test Bose's new audio AR Glasses. The Glasses have three sensors (accelerometer,  gyroscope, magnetometer), bluetooth, microphone and of course bose's very own mini-speakers. The audio comes out near the lobe that - unless is played at max volume - the wearer is the only person to hear it. The sensors can be used to set a virtual object in space and have an audio source coming from the virtual object. While wearing the glasses you can walk around the audio source and have the audio in your ears move based on your position.  

Overall they are an interesting piece of tech, designed and put to production in about nine months - as one of the engineers revealed. I wasn't overly happy with the audio quality - but it might have been due to the fact that I was wearing a small size. Packed up with those sensors, they become an oversize tracking device - almost like a Fitbit. I feel that for my everyday needs - to potentially substitute my earphones - they would be too much. They can't be used with cinema audio systems or home theater systems, but I guess that will change soon. 

## Friday 22 March

I had this planned for the past two months, and finally, a week before its final day, I was able to visit the exhibition about the future of transportation called 'The road ahead: reimagining mobility' at the Cooper Hewitt Museum.

The experience I remember more vividly is one an installation that simulates primarily with sound with some visual aid, how a city street sounds differently depending on its primary users. The simulation goes through 3 different scenarios and always fades back to the current time, and it reimagines a section of the 5th Avenue between 91st and 89st.  

Essentially, the installation simulates the answer to three different 'what if' questions: 
- what if the primary users of this street are automated devices, zipping people and packages to deliver along, how would it sound to a bystander and what is the interaction between pedestrians, passengers and goods. 
- what if the road is taken over by pedestrians and cyclist, what sounds and how people would feel walking alongside it.
- the third scenario illustrates what the purpose of the road is doing now and what are the effects of living, walking, breathing next to a busy traffic artery. 

Something else that captured my interest was the Ultrahaptics Sensory Interface. A relatively small device that pushed air in its proximity to simulate a physical device when a hand moves in front of or above it. To me, that represented the line between technology and magic and how that impression is easy to achieve when looking to a simple black box.

![Ultrahaptics sensory interface](https://images.collection.cooperhewitt.org/344816_b57a500fdcd68a17_b.jpg)
> [Ultrahaptics, from the Cooper Hewitt museum](http://cprhw.tt/o/4wUreD/)


Finally, the experience in the museum was enhanced by a pen device. This allows every visitor to save an object, video, etc., available in the museum and re-visit it online by visiting the museum website and a code that is available on the museum ticket. Although the technology doesn't appear to be perfect - it failed to save a few objects for me - I enjoyed the idea and being part of an experiment that hopefully more museums around the world will follow. The experience and the thoughts that were inspired and generated during the visit can also be retrieved once you're far away from it. 


## Wednesday 20 March

I might have missed something, but I've spent quite some time trying to execute the visualization of two lines in the main loop, attempting to visualize the second in relation to the first. That is once the first line reaches e.g., `y=-30`, show the second line. That works well the first time only, because obviously once the second line movement has started, it gets interrupted once the first line value is less than -30. 

The solution would be to create two independent loops that,  keep the distance between each other, disappear independently once they reach the bottom of the canvas and restart their position to -300, that is the far edge of the ground.

Progress so far not great:
- I have created an array filled with values ranging from -300 to 300 to replicate the main `draw()` loop.
- I can execute each loop independently by creating an `if` statement for each line and these can move freely from each other.
- Unfortunately, I need to start the second, when the first is at a specific `y`. So I'm not sure if I'm closer or further away from the solution.  
- Additionally, when the `if` statement resets, the lines appear overlapped to each other in the center of the screen, assuming they're getting `y = 0`, not entirely sure why.


![](/Users/Diego/Workspace/nyu/DM-GY-6063-Creative-Coding-Spring-2019-Stearns.wiki/images/dpinna_images/three_lines.png)



## Tuesday 19 March

Inspired by the new perspective that the `rotateX` has brought to the table, I decided to play some more and see whether I could obtain some movement. I remember playing - or rather being scared looking at - Wolfstein 3D in my 286 computer when I was a child in the very early 90s. Later on, I've discovered that the game was groundbreaking for being one of the first to call themselves 3D with actually simply simulating the three-dimensional environment by merely introducing a perspective that was in sync with the main character movement.

If the closer grid could resemble this 80s style format:
![](https://i.ytimg.com/vi/Qc7VEJjqaGo/maxresdefault.jpg)

I wanted to see whether I could add some movement, and later on, possibly I could add a 3D object, say a plane that user controlled.
In the beginning, I tried to introduce movement with some lines that move from the far edge of the grid to the forefront. By keeping the grid active below, I discovered that the size of a line is equal to `width`, but it starts at `-width\2` and ends at `width/2` thus achieving a centered perspective.  

![](/Users/Diego/Workspace/nyu/DM-GY-6063-Creative-Coding-Spring-2019-Stearns.wiki/images/dpinna_images/ground_and_line.png)


## Monday 18 March
This week I've started playing with P5js and WebGL. The first (unexpected) change was the shift in the coordinate system. Why surprising? By merely adding 'WebGL' to the createCanvas function the changes are radical and yet loading a simple canvas doesn't communicate that change. 
So, aside from the addition of the z-axis, what surprised me the most was moving the center of the axis to the middle of the screen. Thus the (0,0) - actually (0,0,0) - coordinates no longer are in the top left corner of the screen, but right in the middle of your canvas. 

The new challenge when drawing objects and in general operating with a 3D canvas is starting to think in a three-dimensional space. Now, pen&paper sketches are longer to draw and takes some practice to align hand sketch to the p5js one. The first experiment I attempted to complete was to bring a cube to life and the attempt to place the 'opening doors' experiment in one of the cube's faces. 

I got sidetracked once I started playing with the `rotateX` function. To help me understand how the new grid function, I generated an actual grid system with two simple for-loops.

![](/Users/Diego/Workspace/nyu/DM-GY-6063-Creative-Coding-Spring-2019-Stearns.wiki/images/dpinna_images/grid\ from\ 0,0,0\ only.png) 
> Grid from `0,0,0`
> 
> This is generated by starting the foor loop at `0.0`

![](/Users/Diego/Workspace/nyu/DM-GY-6063-Creative-Coding-Spring-2019-Stearns.wiki/images/dpinna_images/grid-flat.png) 
> Flat grid
>
> Generated by starting the loop at `-width`

![RotateX-grid](/Users/Diego/Workspace/nyu/DM-GY-6063-Creative-Coding-Spring-2019-Stearns.wiki/images/dpinna_images/rotateX-grid.png)
> Grid rotated by `rotateX(PI / 4)`

## Saturday 16 March

When I first moved to New York, I experienced one of the first challenges that, I believe, characterize this city: its subway system. There are pros and cons to the way it functions, but it is undoubtedly one of the less friendly to the non-expert commuters. 

To attempt to familiarize me with this new system, after boarding a few trains in the wrong direction and or entering stations on the wrong side, I browsed for how-tos and shortly afterward I reached the explanation of the history of the NY subway. Was it maybe the way it developed that made it so unfriendly and different between its different corners?

Without too much effort then, I reached a curious designer who made himself known, among other things, thanks to his contribution to the NY Subway map: Massimo Vignelli. After a few hours, I forgot what the original task I set myself to do, and I started watching the last biographic documentary about his works - and his wife's ones - [Design is One](https://designisonefilm.com). 

It was particularly amusing hearing his description of his design of the map of NY subway: "line it's the line, the dot is the station, no dot no station." As the [NYT reports](https://www.nytimes.com/2012/08/06/arts/design/the-subway-map-that-rattled-new-yorkers.html), this simplicity and the choice of colors weren't particularly appreciated by a good chunk of the NY subway riders. 

![](https://www.designboom.com/tools/WPro/images/12b/map2.jpg)
> New York City subway diagram, 2008 by vignelli associates, 2008 - retrieved on [designboom.com](https://www.designboom.com/design/nyc-subway-diagram-2008-by-massimo-vignelli-for-mens-vogue/)
 
 

His map reminded me of a small game it was under development a few years ago by two developers (and brothers) based in NZ, Peter and Robert Curry. Their award -winning game follows the growth of a city and the player has to attempt to create a sustainable and efficient subway system, with variable limits, etc. Their simple design, their map and the way the animation (and sound!) are delivered make for quite an entertaining game. Re-discovering the game made me appreciate some more the simple design used to create the game maps and reconnect once again with the simple principle: "line it's the line, the dot is the station, no dot no station."

![](https://upload.wikimedia.org/wikipedia/commons/thumb/a/a5/Mini_Metro_screenshot_0.png/1024px-Mini_Metro_screenshot_0.png)
> Dinosaur Polo Club (Mini Metro developers) - [Mini Metro press kit](http://dinopoloclub.com/press/sheet.php?p=mini_metro)

## Friday 15 March

I often spend some time thinking about the life span of whatever object we create or purchase - either as individuals or collectively. More often then not, I tend to gravitate around a book about Dieter Rams' works and his design principles. 

Rams became worldwide famous for his designs at Braun and his collaboration with Vitsoe. Looking at his final products and his sketches, what is clear to me is that Rams spent a considerable amount of time thinking about the long term impact of each component. This thinking is then revealed by the way these components are composed together to form a final object - say a radio. The choice of the materials, the consistency of the details - e.g., red dot for the off position - apart from making a great coffee table book, they reveal possibly the secret to how to craft an object in the post-industrial age that could last for generations. ![](https://braundesigns.files.wordpress.com/2009/03/braun03dailyicon.jpg)

I believe this radio - the Braun T-1000 - is the best example of how simple designs, symmetry and smart usage of spaces can be used to craft an object. The hope is then if the components hold - the radio remains easy to use for many years, and requires a manual only for the most complex functions, but certainly not for discovering how to turn it on, for example. 


## Thursday 14 March

A few days ago, during a class-brainstorming/sharing session, I suggested an old application to a fellow student: Polar. This application was created in 2012 by the designer [Luke Wroblewski](lukew.com). This is a simple app designed to create polls and surveys - usually offering a binary choice - and that's pretty much it. However, the app itself, albeit old, is a collection of small design gems that makes it unique. At the beginning of mobile apps development, there was already a full offering of mobile interfaces and applications. What team at Polar did was to polish their app and document it in a way that they created an accessible collection of best UX patterns to be adopted in every future app to come. They surely did not invent most of the design patterns that they list, but they collected them in a single application.

Together with Instagram, they pioneered the Just in Time actions, offering quick movements on the screen to suggest what's next and avoiding showing items that were either irrelevant or distracting in every each moment. They provided the ability to 'show' your password while you're typing it. They adopted consistent patterns across the different features - e.g., re-using the UI for a binary choice in every possible corner of their app. And the list goes on. 

![](/Users/Diego/Workspace/nyu/DM-GY-6063-Creative-Coding-Spring-2019-Stearns.wiki/images/dpinna_images/polar.png)

Polar as an app disappeared after Google acquired it in 2014. Luke's design acumen was recognized by G., and he is now Product Director. A little example of a good designer, distinguished for his talent and passion.


## March 10

### Open the door, close the door

In my mind right now, a cube has six doors, not just faces. If I open a door, I might have six more doors to open, or, quite possibly, twelve options revealing a dodecahedron within the first cube.

Here's my exploration challenge: 
- make a set of doors, 
- place them on one face of a cube. 

So far I was able to create two doors that open specularly to each other.  

While looking for inspiration, I landed on an impressive set of examples by [Purin Phanichphant](http://purin.co/Experiments-with-P5-js) with simple forms and toggle status - although with some quite complicated implementations. His "12: Pyramide" and "5: Cube Farm" were particularly insightful. 

I wished I found this page a few weeks back: [Gene Kogan](http://genekogan.com/code/p5js-transformations/) rotation is explained visually in a way I would have immediately got it when I was attempting to create some rotational symmetry à la Islamic art. 



## March 5

####Assignment exploration

Playing with Progressing in the past few weeks has raised the question: what is the best application for Progressing? Its purpose has been clear from the beginning, but somehow the 'right' application - where it should excel - escaped me. So now, approaching Processing from a different angle has given me the ability not just to follow the themes presented in class, but also explore and wander to find out how CCers have employed Processing and what they came up with it.

One of the first questions I raised was within the UI space, and what kind of UI elements Processing could help build. The idea would be to create something that could leverage the simplicity with which Processing switches from 2D and 3D spaces. That could be applied easily within the AR and VR spaces. Elements that can be interacted with give haptic feedback and perhaps communicate a status - selected/deselected. 

A secondary space could be playing with numbers and follow the path traced by Ben Fry in the Data visualization realm. Does Processing a better job to express data relations than other more established libraries? Namely D3js, Chartjs, and Highcharts. Can it excel by jumping away from the real web2D world to the 3D space and bring data visualization in the AR/VR space with ease? Can that work with news reporting and allow for expanding the options available when visualizing data?

Thinking about the experiments I've done in the recent past, I have the hypothesis that I could visualize my home climate data visually with Processing. Numbers are pretty hard to beat in terms of clarity, but can I remove that half-second mental processing time, to visualize whether the room is too hot and or too dry? 

Some interesting libraries for Processing:
- p5.scribble looks nice, but I can't think of any real-life usage apart from making a page appear wireframe-like.

- p5.scenemanager:
    - embed different UI within the same context
    - avoid page reload/ajax delays 
    - showing a gallery or a dashboard with up to 5 scene

- [NyARToolkit](https://translate.google.com/translate?sl=auto&tl=en&u=http%3A%2F%2Fnyatla.jp%2Fnyartoolkit%2Fwp%2F)


- From Processing to Unity or iOS directly. 

Some inspirational readings:

- [3D UI development](https://www.interaction-design.org/literature/book/the-encyclopedia-of-human-computer-interaction-2nd-ed/3d-user-interfaces#heading_Applications_of_3D_UIs_page_110115)
- [Future 3D UI applications and potential](https://www.interaction-design.org/literature/article/the-ui-of-the-future-3d-user-interfaces-current-applications-and-potential)





## Feb 26

I started looking around in search of an idea to further explore UI development. The concept that so far got stuck in my mind is to use a cube to navigate through menus. Can the movement of the cube suggest a parent/children relationship between categories and can the movement itself communicate users on how to navigate back?
I'm always careful when introducing UI movements and animations as it might be difficult for all users to perceive movement: akinetopsia in its worst form doesn't allow the brain to register any motion, and a person might experience a set of static "images" in their head. Aside from this pathology, users might just be distracted to notice a movement and therefore lose a piece of functional information in how to interact with that part of the UI.

The easy way to solve this is to add yet another part of the UI, e.g., an arrow or a 'back' button, to suggest or remind users how to navigate back or up.

There are multiple challenges to be tackled. I'll be reviewing this (article)[https://www.interaction-design.org/literature/book/the-encyclopedia-of-human-computer-interaction-2nd-ed/3d-user-interfaces#heading_Applications_of_3D_UIs_page_110115] and hopefully find an interesting question to answer. 

## Feb 25

I've been struggling with the assignment as I wasn't able to comprehend how the Translate function effectively works and why there isn't a function such as "shape(CENTER, CENTER)" to facilitate the rotation of items. I've found some funny solutions which in the end didn't help me achieve what I had in mind. I started sketching something inspired by Kandinsky, with simple lines and basic shapes. Before I reached anything conclusive I re-visited the (repetitive patterns)[https://github.com/pds-nyu-idm-cc/DM-GY-6063-Creative-Coding-Spring-2019-Stearns/blob/master/wk04/notes-wk-04.md#pattern] and wanted to re-create something of that sort. Unfortunately, rotating a shape and rotating it in relation to another one, becomes complicated quickly in a way then it is a challenge to make an object from it and calculate a distance and repeat them multiple times. 

One interesting thing though was using the pushMatrix and popMatrix functions to avoid shapes moving together when a translate function is called. 

I've been playing around with P5.js, and I feel that it's going to be simpler to code. I haven't enjoyed the experience with the Processing IDE so far, as it doesn't provide as much help or autocomplete functions as say Atom or Sublime text. It's only convenient when running the java sketch file. 

## Feb 19

After an initial attempt to move the boat into a class object, I had to pause that effort as I wasn't able to add interaction to that object. I found a 'Super Mario' project for processing.js which at least suggests approaches that I should follow. 

I added 'states' to the boat so when the boat is going right or left a different .svg is visualized. Once I introduce the logic for the hull integrity and the obstacles, I can add the 'sinking' state. I will need to check how to add a .gif to processing and, most importantly, how to create one based on my .svg files. 

I keep having issues with the .svg I created from Sketch so that a manual edit of the file is always required. For the image of the wreck obstacles, I've tried to add them up as .png, but I suspect that is having a negative impact on the loading time. 

I can now create a level via class: I need to provide the coordinates for the safe harbor and four obstacles.  I have created three different variations of new obstacles called Pirate islands. I will investigate how to extend the Island object (and/or maybe the obstacle one ?) and insert them into the level object. 


## Feb 12 

After much doodling, I finally have half of an idea to eventually make into a game. The basic concept is to drive a sailboat to an island. I 'discovered' that .svg files can be inserted into Processing and they can be manipulated if needed. For now, I'm going to use this feature to save time on the drawing part.

To be able to reach the island, I need to calculate whether the boat has finally arrived in the island area. Once that is true, I can show a 'game over' screen. Finally, I used royalty free sounds: one for the background [water noise](https://freesound.org/people/Pfannkuchn/sounds/360630/), and one ['ta-da'](https://freesound.org/people/plasterbrain/sounds/397354/) for the game over screen. 

More available at[Freesound](https://freesound.org)

## Feb 5

### Describe yourself and your current professional or creative practice in 1-2 paragraphs

Hi! I'm Diego, I'm originally from Italy but spent quite a few years in London, UK. I've worked for about 8 years as a UX designer. I like variety, so I've enjoyed designing in a broad spectrum of products (iOS & Android mobile apps - Blackberry too [sic!], responsive websites and web applications, desktop software, experience design) and different sectors (Automotive, Academic, Healthcare, Insurance, Banking, Finance, Sports Betting, Pharmaceuticals, NGOs, Manufacturing, Social media, Advertising).

Lately, I've been playing with Python and Nodejs and various sensors and boards (ESP8622, raspberry pi) to create small products end-to-end (from hardware to software).

### Include images and links
- [diegopinna.com](diegopinna.com) a selection of works from my portfolio
- [Flickr](https://www.flickr.com/photos/dpinna13/) some pictures I take and edit

### What kind of work are you interested in exploring during this class.
- new ways to create a UI navigation for a small system (e.g., car dashboard, ATM, tickets kiosk or similar)
- a paradigm for cross-cultural UIs (what Ikea's instruction achieve without words, or car symbols, applied to any other sector) that also considers accessibility from the ground up. 

## What Inspires me
### What are your current inspirations?
- I find a lot of exciting projects and collection of ideas in Github and HNnews. "Behance" and "Creative Review" are an excellent gateway to other creative sectors that otherwise would be difficult to explore. 
### People, projects, places, activities, tech and non-tech related:
- Ustwo's Monument Valley games: [Monument Valley 2](https://ustwogames.co.uk/games/monument-valley-2/)
- Luke Wroblewski, [lukew.com](lukew.com)
- Julie Zhuo, [The year of the looking glass](https://medium.com/the-year-of-the-looking-glass)
- [Simon Stålenhag sci-fi paintings](http://www.simonstalenhag.se) (e.g., [Incident on the edge of town](https://www.redbubble.com/people/simonstalenhag/works/22450837-incident-on-the-edge-of-town) 
- Dieter Rams' various projects, e.g. [Braun T1000 radio](http://dasprogramm.co.uk/shop/braun/view/27)
- Vignelli's design ideas and execution: [1972 NY subway map](http://www.openculture.com/2014/05/designer-massimo-vignelli-explains-his-iconic-1972-new-york-city-subway-map.html), [Demitasse](https://www.dinnerpartydownload.org/design-is-one/).

## Home climate: A project to discover and play with electronics and boards.

I've owned a raspberry pi for many years, and I've destroyed a few, installing different OSs in them and keep them always on. I never took interest int he GPIO ports, but I suspected they were somehow important. After the finals in December, I decided to dedicate some time in playing with soldering, electronics and these magic GPIO ports. 

What I decided I wanted to create was a set of sensors to measure temperature and humidity in my Brooklyn flat. I suspected that the air was a bit too dry and even with the radiators turned off it remains incredibly hot. 

After some research, I found the cheap DHT-11 as nice sensors and discovered the ESP8622 board. Multiple firmware can be loaded into these wifi boards but having a little bit of familiarity with python, I decided to opt for the [Micropython firmware](http://micropython.org).
I dismantled a couple of old USB power banks I had lying around and created a few sensors that every 30 minutes check humidity and temperature and send it to a local raspberry pi. In here a [Flask server](http://flask.pocoo.org) (yet again, python) is receiving the data from the sensors and provides a simple visualization. 

Apart from the personal satisfaction to have 'built' something (more like put together) I believe these small sensors respect the need for data and the ability to use technology for something useful, without compromising in privacy, without creating the need for a large infrastructure and without needing a lot of electricity. There's the opportunity to optimize these sensors a bit and make sure they can run for months on a single charge. 