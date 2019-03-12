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