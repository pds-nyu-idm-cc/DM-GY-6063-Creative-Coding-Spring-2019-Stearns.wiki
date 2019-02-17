# Phillip's Creative Coding Journal

## Tuesday February, 12th

Today I went through GitHub hell...

The .DS_Store file has plagued our class branches for weeks, but finally there may be an end in sight. After many painful manual merges where I tried to manually remote the pesky file from pull requests and ultimately our class repo, it seems that we are making some progress.

Today, we started off class by making sure everyone had successfully updated their branch by reviewing [these steps](https://github.com/pds-nyu-idm-cc/DM-GY-6063-Creative-Coding-Spring-2019-Stearns/blob/master/github_help/github_merging.md). The big item to check is that everyone has .DS_Store in their .gitignore file, set by clicking Repository > Repository Settings > Ignored Files and making sure that it's the only line present.

We went over best practices of keeping our branches up to date. The first thing we should always do when sitting down to work on class material, is update the branch:

Inhale, Fetch from Origin, Merge Upstream/Master into Current Branch, Push to Origin, and Exhale.

There's also a new walkthrough on cloning and editing the wiki for posting journal entries that I promised to make.


## Monday February, 11th

This past week, I had three major projects to balance. First was a major installation for the Swiss furniture company [USM](https://www.usm.com/), second is a class on Ethical Hacking that I'm teaching at [Pioneer Works](https://pioneerworks.org/classes), and last but not least is a really awesome class on [Creative Coding](https://github.com/pds-nyu-idm-cc/DM-GY-6063-Creative-Coding-Spring-2019-Stearns) that I'm teaching at NYU.

### USM Light Happenings

![](images/pstearns/usm.gif)

The project for USM was for a launch event featuring their new Haller E system of integrated lighting and device charging. I pitched to create a computer controlled installation that would use physical simulations to dynamically animate the lighting of LED elements placed throughout two sculptures they designed especially for the event.

The system I built for them uses [Processing](https://processing.org) and Arduino and uses the communication protocols [I2C](https://www.i2c-bus.org/) and [TCP/IP](https://en.wikipedia.org/wiki/Internet_protocol_suite). Basically, a Graphic User Interface allows a guest to control the behavior of the light animations wirelessly.

![](images/pstearns/rPi.jpg)

I setup a WiFi network in the space, to which I connected a Server and Client. The Client was a Processing application that can run on OSX, WIN, or Linux. The Server was a Processing sketch running on a [Raspberry Pi](https://www.raspberrypi.org/) 3 B+. These two sketches used the .net Processing library to communicate over WiFi via TCP/IP.

![](images/pstearns/ATTiny85.jpg)

The Processing Sketch on the Raspberry Pi communicates to [ATTiny85](http://www.attiny85.com/) chips running software programmed with Arduino to convert I2C messages into analog output via Pulse Width Modulation to individually control the brightness of 24 different LEDs.

![](images/pstearns/event.jpg)
