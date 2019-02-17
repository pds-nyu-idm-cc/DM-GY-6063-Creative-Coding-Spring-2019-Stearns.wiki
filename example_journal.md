# Phil's Creative Coding Journal

## Saturday February, 16th

### Lock Picking @ NYC Resistor

![](images/pstearns/lockpicking.jpg)

I took a lock picking class at the [NYC Resistor](https://nycresistor.com) maker space in Brooklyn. NYC Resistor was started 11 years ago. It's a membership based organization but is open to the public for sharing and making twice a week, Mondays and Thursdays. Workshops on offer cover a range of different topics. This lock picking workshop was lead by Dat Phan, a friend artist and technologist.

![](images/pstearns/circuitbending.jpg)

When I started coding as part of my creative practice, I was coming from a background of hardware hacking. Circuit bending was essentially a form of reverse engineering with the goal of creative expression as opposed to creating functional devices. In the last two years, I've been working on [a project](https://open-vault.com) that revisits these roots in hacking, but is focused on network security and computer hacking.

I've attended a couple of different security and hacking related conferences. At these events there are almost always lock picking villages, places where people can learn to lock pick, or level up their skills as a way to blow off steam. I never gave them much of a thought, but after picking my first lock, I understand why it has its place as a staple of hacker conferences.

![](images/pstearns/root.png)

Picking a lock is like security hacking in many ways. There's that rush of aligning all the pins and feeling the cylinder give way and the lock spring open in your hands. "I'm in". It's the same kind of rush one gets from completing a capture the flag challenge, taking advantage of a vulnerability to gain root access on a system.

Locks, like computers are all around us. We use them without a giving second thought to how they work. When I first started learning about what was between me and the Internet, a whole new world opened up. I can't look at a WiFi access point or locks in quite the same way again.

## Tuesday February, 12th

Today, I went through GitHub Hell.

I've attempted to use GitHub as a teaching platform in the past, inspired by the School For Poetic Computation, but haven't been able to work through conflicts when they crop up. Conflicts are bound to happen when collaborators are working on the same file. Conflicts are meant to be resolved as a negotiation between the editors in order to reach consensus on the changes they've each made.

The conflict we've been seeing in the class pull requests and merges has be the result of conflicts in the .gitignore and .DS\_Store files. The .DS\_Store is a hidden file (files that start with "." are interpreted as hidden in Unix/Linux systems).

Every time a conflict occurred, I'd have to switch back and forth between the terminal and the GitHub app to manually resolve it, either by deleting the rogue files or editing conflicting files. At some point during the merges, the authentication on my app started failing, without apparent reason preventing me from merging from the .app.

I was able to manually resolve conflict and merge requests from the command line interface and during class rent through to make sure everyone's branches were up to date, especially with changes to the .gitignore to prevent .DS_Store files from breaking in and messing up our repo.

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


I've been considering demoing the code in class as an example of how I use code in my creative practice and how I can adapt it to commercial work.
