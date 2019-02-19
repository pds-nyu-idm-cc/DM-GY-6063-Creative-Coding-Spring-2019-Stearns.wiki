# Phillip's Creative Coding Journal

## Monday February, 18th

![](images/pstearns/leak.png)

Following the 2016 elections, I turned my attention to how the Internet has become weaponized. Focusing on the present, to better understand what exactly is going on has been an ongoing project.

In 2017, I was visiting artist for 3 months at the Hochschule Düsseldorf's Institute for Research and Applied Arts (IRAA), and held a seminar titled, [Digital Dark Age](https://github.com/phillipdavidstearns/-000000).

Just prior to my time in residence, the infamous Wikileaks published a trove of documents purportedly obtained from the CIA detailing its covert cyber operations division. I've since been obsessed with learning more about what state sponsored threat actors are up to in cyber space. Following threat intelligence blogs and research on malware conducted by security firms indicates a strong overlap between state sponsored hacking and criminal activity.

Some of my research has presented opportunities to access leaked data. While in Paris giving a talk at Parson's, I stumbled across links to a torrent of files stolen from the Macron presidential election campaign. The elections were a few days away, and clearly someone was trying to influence the results, but I was curious to got through the data myself, not to let media agencies summarize the contents. I wanted to approach it with an open mind, without an agenda except to observe what was actually there.

![](images/pstearns/pwned.png)

Today, I had a similar opportunity. About a month ago, I received an email notification in my inbox alerting me that my email address was found in a massive database of stolen passwords, called Collection #1. The alert came from [Have I Been Pwned](https://haveibeenpwned.com/), run by Trevor Hunt. He's written a [post on the "breach"](https://www.troyhunt.com/the-773-million-record-collection-1-data-reach/), detailing its contents: 772+ million unique email addresses.

What's more is that in the past weeks, word has been spreading that what Trevor has access to was not only just a part of the original Collection #1 database, but that there were also Collections #2 - #5 and others out there. There's over 1TB of data in these collections; much of it compressed.

What am I going to do with it all? First, I want to know which of my email addresses and passwords have been exposed. Second, I want to find a way to make something beautiful from this mess. The only way to manage this much data is with automation. I'm going to be working on putting together a suite of tools to help me sort through, analyze, and rework the material in the coming months.

Some ideas for reworking the material involved semantic analysis of the passwords, to see if some of the 1337 speak changing of letters into numbers and symbols can be understood by a machine, and then teach that machine to create poetry using only exposed passwords.

An easy task, would be to do basic statistical analysis and create a force directed graph of passwords based on frequency, but then also on their morphology.

[Spam Poetry](https://en.wikipedia.org/wiki/Spam_poetry) anyone?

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

Today I went through GitHub hell...

![](images/pstearns/hell.gif)

And survived!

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


I've been considering demoing the code in class as an example of how I use code in my creative practice and how I can adapt it to commercial work.
