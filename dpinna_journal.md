### [Hello, I love you won't you tell me your name](https://youtu.be/rX9Nb4KM9OQ?t=23)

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