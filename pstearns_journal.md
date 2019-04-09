# Phillip's Creative Coding Journal

## April 9th

### UNSTAGRAM @ ON CANAL

![](images/pstearns/unstagram.png)

**What:** The premiere of a new video work by Phillip David Stearns<br>
**Where:** Wallplay's ON CANAL project | 312-322B Canal St. NY, NY<br>
**When:** April 11th, 2019 (opening @ 6:30) - Mid May

## April 7th

### Installation Day for Tauba Auerbach

Progress on this project has been good. I was stuck on a motion control issue involving rotary encoders and feedback. Basically, the gear head motors Tauba selected were right for the job, but if we were to run them directly from the controller board using only pulse width modulation (PWM) for speed control, then at slower speeds, they would not have enough torque and would slip. The motors are equipped with rotary encoders that output a quadrature signal; two 50% duty cycle square waves, 90 degrees out of phase. This signal can be used to determine the position, direction, and by extension, speed of the motor.

The flaw was in my approach, thinking that speed would be the factor I wanted to control. Speed should have had some relationship to the power, which is represented by number sent to the controller board to set the PWM driving the motion of the motors. Attempts to measure position and then control power to set the speed resulted in wild oscillations, overshoots an fault messages from the controller board (over current).

The solution was to solve precise positioning of the motor. If I could have the motor reliably move, stop, and hold on a position, then speed would be a factor of how frequently and by how much I adjust the target position. This was achieved by making power proportional to the distance from target and speed dependent on position. Position was key and came down to this:

```
float distance = (m1NextPos - m1PosComp); // calculate the distance between current position and target
m1Power = ease(m1Power, constrain(powerScalar * distance, -200, 200), powerEasing); // calculate and ease to  new power setting
if ((abs(m1Power) < powerCutoff) && (abs(m1Speed) < speedCutoff) ) { 
	m1Power = 0; // if the motor is close enough to the target, kill power to prevent whining and oscillation
}
md.setM1Speed(m1Power); // apply power settings to motor
stopM1OnFault(); // if something goes wrong (over current) stop!
```

## April 6th

### Hack The Box @ Hack Manhattan

We are still working on the same box but made some good progress. The credentials we found from the previous session eventually got us into the database, but we had to choose the right too and the right options for it to work. I had worked on this box a bit during the time between teaching and working with Tauba but found most of that time was spent learning how to navigate the database.

As it turns out, the database contents were totally useless. The next step was to use access to the database to setup a scenario that would allow us to capture credentials. With three of us all working on the problem, we were able to retrieve newer shinier credentials. By the end of the day, I managed to use these to get a user privilege shell.

Nest step: root!

## Saturday March 30th

### Hack The Box @ Hack Manhattan

Meeting up against with the crew at Hack Manhattan for my third box. This box is a bit more difficult than the previous two and offers an entirely different attack surface. A quick scan reveals a file sharing service, and database and possible remote admin tool.

We spent a good 4 hours enumerating the services and puling together clues. We still don't have user access to the system yet.

Some of the tools we used:

* Impacket python library
* nmap
* smbclient
* rpcclient
* metasploit
* libre office

We found some credentials and know that our next step is to access the database, but haven't found the right tool for the job.

## Wednesday March 27th

### Motion Control for Tauba Auerbach

A favorite artist of mine, [Tauba Auerbach](http://www.taubaauerbach.com/), recently reached out about working on a piece for an exhibition planned for April 12th at the Artist's Institute. If you're not familiar with her work, you should really check it out. I may have even posted it as inspiration or used some of her images in past lectures.

![](images/pstearns/tauba.png)

The piece is simple, involving two motors and a peristaltic pump to coat a suspended from made with steel cable with bubble soap and to gently part those cables to form a membrane. I've done very basic work with motion control in the past, but not quite in this context, so it'll be challenging and exciting. Many firsts for all involved as this is Tauba's first robotic/kinetic sculpture (if you don't count the giant pipe organ!).

The tools I'll be using are:

* [Arduino UNO v3](https://www.pololu.com/product/2191)
* [Gear Head Motors](https://www.pololu.com/product/2827)
* [Dual G2 Arduino Shield](https://www.pololu.com/product/2517)
* [Peristaltic pump](https://www.amazon.com/gp/product/B071F46P44/ref=ppx_yo_dt_b_asin_title_o05_s00?ie=UTF8&psc=1)

## Sunday March 24th

### Hack The Box @ Hack Manhattan

This weekend I met up with a member of Hack Manhattan to take on the next Hack the Box challenge. This time it was just the two of us, with little to no experience either building or breaking web apps and this box was all about real world vulnerabilities in web apps.

Though rated as easy, it was tough to get the initial foothold into the system. As usual, it seemed like a.) there was more than one way to hack the box, b.) there were loads of red herrings, especially if you didn't know what to look for. My coding experience in Processing and P5.js, didn't really get me too far at all. It was my prior experience tinkering with Python that really came in handy, though you really had to have some familiarity with PHP, JavaScript, API requests, Python, and C++.

Some of the tools I used in the challenge:

* Nmap (Network Mapper)
* Firefox running foxyproxy + web developer tools
* BURP Suite
* Python
* gcc compiler
* msfvenom - metasploit payload generator

It looked like one of the last vulnerabilities could be exploited using metasploit. Al though I have gotten comfortable enough with the metasploit console for recond and initial exploitation, I had never worked with meterpreter sessions before so I gave that a shot. I managed to start a reverse shell on the box, open a session in metasploit and upgrade it to a meterpreter session, but wasn't able to do anything with it. Still have a lot to learn there.

Hack the Box has a policy about not publishing hints or specifics about the boxes until they're retired, so I can't really get much more into it than this.

## Friday March 22nd

### This is Joe...

![Insert Picture of Joe Here](images/ptearns/joe.png)<br>
Name changed to protect identity.

Joe, or Joe's brother, left an old hard drive of their's in a publicly accessible e-waste recycling deposit. This wouldn't be a problem if the drive had been properly erased before being disposed of.

### Don't Be Like Joe!

![](images/pstearns/drive.jpg)

What was on Joe's drive? Thankfully not anything beyond 2012, but still, there was a lot that Joe left exposed by not properly erasing his drives before disposing of them. Yes, I looked. Being naturally curious, I poked around, but I wasn't looking for nudie photos (I didn't find any. Joe is a respectful gentleman). I was after information that a.) would allow someone to steal Joe's identity, b.) information that would give a motivated individual access to Joe's passwords at other places, like work.

Here are some keys items I want to focus on:

* Scans of IDs: Passport, Driver's License...
* Tax Forms
* Apple Keychain

### Identity Theft

Tax documents have a lot of personal information, from past addresses, places of employment, income, social security number and possibly personal information about spouses, property ownership or investments.

For malicious actors, someone else's personal data is a ticket to doing other more nefarious things. An ex of mine had her identity stolen and had to go through additional screening (private interview and identity verification) whenever returning from an international trip. A minor inconvenience, but this all illustrates a bigger point:

Your identity is valuable and you should protect it.

### Credentials

Leaving your credentials accessible to malicious actors or choosing weak passwords is literally giving someone else the ability to take over your online identity, not only to impersonate you, but to possibly block you from your social media accounts and wipe out all of your activity on accessible platforms.

What's that? Everything is safe because you store it in your keychain? Well... it's only as safe as your password is strong.

### Cracking the Safe

I'm known for advocating for the use of a password manager and sometimes get asked why I don't just use the Apple Keychain. The number one reason is that they're vulnerable to brute force attacks.

Brute force attacks involve using a program to try out a lot of different password combinations until one works. The code to do this is readily available online. I found a python script [here](https://github.com/ziman/keychain-bruteforce).

Python come installed on most MACs so setting up to use this is simple, even if you've never used the terminal before. Hint: these steps involve running commands in terminal.

1. Press `command+spacebar` and type `terminal`, press enter when Terminal.app is selected.
2. You need `git`. Not sure if you have it? Run `git --version`. If get a "command not found", checkout this [installation guide]().
3. Change to a directory to clone `keychain-bruteforce`. Something like `cd /usr/local/opt` is good.
4. Clone the repository: `git clone https://github.com/ziman/keychain-bruteforce.git`
5. Change to the cloned directory: `cd keychain-bruteforce`
6. Run `python bruteforce.py` to run the script and you should get the following output:

```
usage: bruteforce.py [-h] -w WORDLIST [keychain]
```

You need to supply the path to the wordlist and the keychain file. There's a way to generate ta wordlist using the `mkwordlist.py`, but I opted for using a well known list of plaintext passwords exposed in the hack of RockYou.com ([checkout the story behind RockYou](https://darknetdiaries.com/episode/33/)).

In the end, the command I ran looked like this:

```
python /bruteforce_threaded.py -w rockyou.txt login.keychain
```

And off it went! The RockYou list has over 14 million passwords. You should never use these passwords as they're as good as not having one. So how long was it going to take my laptop to crunch through all 14 million? As written, 7-8 days. A while but I could just leave a dedicated computer running this program and if the password is in the list, it would find it.

But I'm impatient and lazy, and had enough experience with python that I wrote a version of the script that utilizes the CPU better through a technique called multi-threading

![](images/pstearns/python_brute_forcer.png)

So did I find it? Yes... in just under 8 minutes... and guess what it was...

![](images/pstearns/nice_password_bro.png)

But did it actually work? Can we unlock the keychain with this? Let's try it out on the gmail account entry.

![](images/pstearns/gmail.png)

Nope. This did not disappoint. Not. One. Bit. Joe has a great sense of humor, but downright... poopy password habits.

OK so now we're getting to the lessons learned:

1. Securely erase your media before recycling. Ideally though, you should encrypt your data with a strong password in the event of theft or misplacement.
2. Use a password manager. No, not keychain, not a plaintext file with all your easily brute forceable [permutations](https://github.com/madglory/permute_wordlist). Something like LastPass or 1Password.
3. Use Two Factor Authentication wherever you can and all the time. This will ensure that if someone does get a hold of your credentials, that they'll have to clear another hurdle and you should setup your accounts to receive an alert when this activity is detected.

Has your email address been involved in a breech? Are your passwords exposed? Find out the answers to these questions and more at [Have I Been Pwned](https://haveibeenpwned.com/)

## Thursday March 21st

### Interactive Display for Harrison and Star

I'm doing some preliminary research for a potential project with Harrison and Star. The project is to create an interactive display that captures peoples' portraits in a network graph. It would be presented on a large screen in a conference and simple to interact with.

So far I've been exploring ways of causing particles to gravitate to regions of an image, directly applying some of the ideas in the previous post to live camera feed. The first step is to get the video into processing, then convert it to grey scale and make the dark region pull nearby particles toward them.

### Setup: Gathering Materials

I installed the Processing foundation's **video** library to import my web camera's video stream into my sketches. The idea being that I'd convert the image to greyscale and use the brightness as the force field to move points around. After that I'd work to see how well the system created a sense of a face or shapes as particles, then as network graphics.

We covered libraries just before break, but didn't really go over it in detail. I've put together a guide so that you can import libraries to give you access to extended features to explore and integrate into your projects. Check out the [Library quick guide]().

### Process: Chasing ideas

My process starts with a question or an idea. This particular project started as a prompt from a prospective client to create an interactive work that doubles as a photo booth, in the style of another artist.

Generally when I do client work, as long as it isn't too close to my art practice, I'm able to keep things separate and they each fulfill me in different ways. I'm drawn to the challenges of translating something that is visually beautiful into a set of instructions that have their own emergent and surprising results.

This kind of work is very process oriented. First there is a question of whether a thing can be done. The presumption is always "probably", but then the task must be described in terms of how to approach representation in terms of processes.

### Exploration: Tests

![](images/pstearns/test_01.GIF)<br>
This is the initial test mapping brightness to a topology and using that to roll balls to dark areas.

![](images/pstearns/points.png)<br>
Let's remove the image and see whether we can make out my face.

![](images/pstearns/networks.png)<br>
Drawing lines between points that are close, but not too close.

![](images/pstearns/edges.png)<br>
This didn't work out too well. Was using convolution to create dark edges, but points get stuck in the noise.




## Wednesday March 20th

### Image and PVectors

I've begun exploring different approaches to generate force vectors based on images and pixel data.

One of the biggest challenges in creative coding is figuring out how to make interesting and meaningful connections between abstract coding concepts and emotions or ideas. Sometimes you have a clear goal in mind with a very well defined path to executing and little opportunity to deviate from that path. Other times, your goals may be open ended and oriented to finding the expressive properties of a system.

When you're building a system from scratch, as we are doing in this class, it's easy to get overwhelmed by the multitude of possibilities that we freeze. It's also easy to get stuck, not knowing how to proceed once you've reach a certain point. One way to overcome these stumbling blocks is to focus on only one possible way forward at a time.

For a while now, I've been playing force driven particle systems and coupling them to other processes I use in my practice, such as pixel sorting or datamoshing. Once a particle system is coupled to an effect, it can become challenging to rethink how these particles are directed to move. There are a few options available:

* Gravitational Attraction
* Magnetic Fields
* Flocking

Flocking was my first introduction to complex force directed movement. Prior to this, I was working with gravitation and mass-spring systems. When dealing with datamoshing, the use of vectors based movement to spread pixels like a fluid, there were a few techniques I had left unexplored:

* Creating a non-uniform force field from Image Brightness
* Creating a non-uniform force field from Image Hue
* Mapping to Optical Flow data

I've recently made some progress on creating a non-uniform force field from image brightness. The concept behind translating image brightness into a force vector has to to with treating the brightness as a `z` coordinate perpendicular to the `x` and `y` pixel coordinates.

![](images/pstearns/triangulation.png)

At any given location on the image, three nearby points form a triangle. The plane containing these points approximates the slope of the image brightness at that location. The amount of force in the direction of that slope is a projection its normal vector onto x, y space.

We can use this force to guide objects to appear to move from brighter regions of an image to darker ones. In the case of the example I've put together ([noiseNormalMoverInMotion.pde](https://github.com/pds-nyu-idm-cc/DM-GY-6063-Creative-Coding-Spring-2019-Stearns/blob/master/wk08/examples/overBreak/noiseNormalMoverInMotion/noiseNormalMoverInMotion.pde)), the greyscale image is generated with the `noise()` function. It uses perlin noise to create a random, non-uniform output in up to three dimensions. After specifying x and y inputs, changing the z input to continuously will alter the shape of the non-uniform force field.

![](images/pstearns/topo.png)

The next steps are to use a still image to provide the force field, swap that out with web camera input, and then add image controls for brightness and contrast.

## Saturday March 17th

### Hack the Box @ Hack Manhattan

Today I hacked my first box on [Hack the Box](https://hackthebox.eu) with a crew of folks at the hacker/maker space, [Hack Manhattan](https://hackmanhattan.com/).

Hack the Box is a safe place to learn and test out security hacking skills. There are servers setup with different virtual machines that members can log into over a VPN and try to gain access to. The boxes various challenges, most of which are based on real-world situations.

The goal of each challenge is to get both user and root level access on a box. This is done by using various techniques that cover a range of different skill sets and knowledge sets. Points are awarded to hackers based on the level of access gained and the level of difficulty on the box.

My first box was, netmon, a machine that was running an out of date and vulnerable version of a network monitoring service. The process of gaining access starts with enumerating the different services available on the box. Some have open ports for services like web-portals, FTP access, SSH access, or other services that can provide clues or access to the box.

It was a huge learning experience, and it definitely helped to be working in the presence of a few more experienced hackers, folks who are professionals in IT and security for major international banks.

No, hackers are not evil by nature. See this definition from the [Jargon File](http://www.catb.org/~esr/jargon/html/H/hacker.html).



## Thursday March 14th

### Ethical Hacking II: Network Discovery

This was the final installment of a 4-module ethical hacking workshop series I led at Pioneer Works for folks with non-technical backgrounds. The topic of network discovery has to do with understanding what networks consist of, how they're put together, and how to discover what devices are connected and how their communication is managed.

I became curious about the subject following Edward Snowden's disclosure of NSA spying operations. The idea that someone could "tap" into my web browsing activity was something I was vaguely aware of, but unable to fully grasp up until that point. I was an internet user, but more or less ignorant of how this worked on a technical level.

Without knowing exactly how one could intercept internet traffic or what it looked like, what information could be obtained by it, I was in complete darkness as to how to prevent or detect it. I simply lacked the tools and the drive to clear the technical hurdles to gain deeper insight.

This changed in the wake of the 2016 presidential race, when I started focusing my attention on the weaponization of internet technologies. In the process started from the bottom up. Learning networking by learning the tools that allow network administrators to gain visibility into their networks. These are widely available, many for free, allowing anyone with the slightest curiosity to explore and learn.

Some of those tools are:

* `tcpdump` - a packet capture tool that comes loaded on most operating systems
* `ping` - a call and response tool used for troubleshooting network connections
* `arp` - a tool for examining and editing Address Resolution Protocol or ARP tables
* `nmap` - Network Mapper, an industry standard tool used to, well, map networks, amongst other things
* `wireshark` - An industry standard packet capture and analysis tool.

For this workshop I setup a lab to test these tools, consisting of:

* An isolated wireless network
* A machine hosting a half dozen Virtual Machines for scanning practice
* Two ways to setup a Kali Linux system for performing scans and network auditing.

A major shift in perspective that I hope to impart on the participants, is the idea that all of us are system administrators. Even if we don't have a WiFi router in our homes, or a laptop, our cellphones are networked devices. They contain sensitive data and need to be secured. The ability to control who has access to data and processes—the flow of information through a device or system—is the primary role of the sys admin.

For those of us with our own home networks, this workshop provided a few tools and techniques for seeing what devices are on a network, what services they're running, and some techniques for identifying suspicious activity.

## Sunday March 10th

### Automating File Transfers Between Raspberry Pis

![](images/pstearns/forever.jpg)

I was put in touch with artist duo [Eva and Franco Mattes](http://0100101110101101.org/) about a project they're working on in which files, personal images of theirs, need to be passed through an ethernet cable, back and forth, forever. 

>Hey,
>
>we're working on a new thing and we need some tech help, we can pay a fee for the time, maybe you can do it or you know someone who could? It'd have to be here in NY so we can meet you/him/her…
>
>in a nutshell: setting up 1 or 2 small computers (raspberry pi?), offline, so that they exchange data (stored locally, inside the computer) between each other, through ethernet cables, back and forth, forever,
is this something you could do? other people?
>
>pls lemme know,
>thanks so much!

I'm a fan of their work and just so happened top have worked recently with Raspberry Pis, using them in the USM project to run a networked interface implemented with Processing, so I reached out.

I can't share too much about the details of my work on the project, but if you'd like to see the code I'm writing, I can show you in person before class.

So far the work has involved:

* Setting up two RPis with a stripped down version of [Raspbian](https://www.raspberrypi.org/downloads/raspbian/).
* Configuring the devices to use permanent IP addresses over an ethernet connection.
* Setting up [ssh](https://www.ssh.com/) keys to allow for automated passwordless remote login and secure ftp.
* Writing a [bash](https://www.gnu.org/software/bash/) script that automatically downloads files from a connected device.


## Thursday March 7th

### Ethical Hacking II: WiFi Attacks

![](images/pstearns/wifi-router.jpg)

The last of my workshops at Pioneer Works started today, [Ethical Hacking II session 1: WiFi Attacks](https://github.com/phillipdavidstearns/Ethical-Hacking).

The attacks we covered included WPS brute force and pixie dust attacks as well as offline brute force dictionary attacks against WPA and WPA2 security protocols. Most importantly, we discussed way in which these attacks can be defended against by changing router settings or by setting up secure passwords. 

In the case of WPS, if you can't disable to settings, and your device is vulnerable to either the pixie dust or brute force attacks, then you should probably consider upgrading your router. The WPA attacks we looked at involved brute forcing passwords offline, but this can be rendered pretty ineffective if you have good password habits.

Check whether any of your passwords have been exposed by entering your email address at [haveibeenpwned.com](https://haveibeenpwned.com/). There's even a feature to [test your passwords](https://haveibeenpwned.com/Passwords). I know... aren't you just giving away your password? Well, shouldn't you be changing them and using a [password manager](https://www.techopedia.com/definition/31435/password-manager) to maintain them?

I visited the [Lower East Side Ecology Center](https://www.lesecologycenter.org)'s [Gowanus Reuse Store](https://www.lesecologycenter.org/programs/ewaste/reuse-store/) to do some shopping for old routers. I was able to get loads of different routers, some more vulnerable than others, for $5 each!

Students who were first to pwning one of the routers in class got to take them home!

## Sunday March 3rd

### Creative Coding II - Pixel Sorting and Datamoshing

Another weekend, another workshop at Pioneer Works. Creative Coding II was for folks who had taken the Creative Coding I workshop or who already had experience working with Processing. We took a deep dive into recreating two of my favorite glitch art techniques.

I did a little digging around to see if I could find any documentation of pixel sorting prior to the well known work of [Kim Asendorf](https://cargocollective.com/kimasendorf/Mountain-Tour), but could not. For now, it would seem that Kim set in motion a visual trend in Glitch Art. He released the Processing [code on GitHub](https://github.com/kimasendorf/ASDFPixelSort). I'd highly recommend checking it out. If you want some ideas about how to modify it, hit me up on Slack!

![](images/pstearns/asendorf.png)

[Datamoshing](https://www.youtube.com/watch?v=nS7QvOX8LVk) was popularized before pixelsorting, tapping into the creative aspects of compression artifacts and errors in video streams. By intentionally corrupting or modifying MPEG-4 compressed video stream data, one can produce a number of different datamoshing effects. I was able to trace the technique to 2007 and the artist Takeshi Murata, but prior to that, I wasn't able to find any definitive examples or references to the term.

![](images/pstearns/takeshi.jpg)

In the workshop, we didn't do an datamoshing, but we did try to recreate a similar effect by copying and pasting a region of an image back into itself but shifted over slightly. Have a look at the [class repository]() for ideas!

![](images/pstearns/moshed.png)

## Thursday February 28th

### Ethical Hacking I - session 2: Kali Linux

On Thursday, I met with my Ethical Hacking workshop participants for the secong session of the introduction to ethical hacking. The first session was a general overview of cyber hygiene, ethical hacking, the command line interface and bash scripting. This second session focused on getting students prepared for the second mondule by walking them through the setup of a Live bootable USB version of Kali Linux, the essential platform for penetration testing and ethical hacking.

![](images/pstearns/hacking.gif)

For those of you interested in ethical hacking and would like to learn more, feel free to [checkout the workshop repository](https://github.com/phillipdavidstearns/Ethical-Hacking). The first section really is a deep dive introduction into bash, the default shell for the OSX command line interface. If you've never used the terminal app before (I've used it in class to update the GitHub repo), this will get you up to speed on the basics.

![](images/pstearns/encrypted_persistence.png)

There wasn't a lot of coding going on in this workshop. We were literally just following instructions carefully. In the end, we installed homebrew, downloaded balenaetcher, gpg and wget. Used the gpg and wget tools to verify the checksums of our files. Then we burned the Kali .iso to our thumb drives. We then booted into Kali Linux Live to setup an encrypted persistence volume to keep our work and files safe. To wrap up, we connected to the Internet using Panda PAU05 USB WiFi adapters.

A snag that we ran into had to do with hardware compatibility issues on new MacBooks. The new laptops implementing the T2 security chips required extra steps to enable booting from an external device. I'm still not 100% sure what security vulnerabilities this opens up for those folks with the new Macs, but it's probably beneficial to get a throwaway laptop from somewhere if you're going to do anything that you don't want tracked. You won't have to worry about advanced hardware security if you're booting into Kali on a chrome book.

![](images/pstearns/letsgethacking.gif)

Looks like the second session is going to happen. I'm going to head down to the Lower Eastside ecology center to see if I can pickup any crackable WiFi routers ;)

## Saturday February 23rd

This weekend I'm teaching a two-day intensive workshop on creative coding at [Pioneer Works](https://pioneerworks.org). I've posted those resources on my personal GitHub:

[https://github.com/phillipdavidstearns/Creative-Coding-Workshops](https://github.com/phillipdavidstearns/Creative-Coding-Workshops)

The premise of the workshops was to start with the basics of drawing in Processing, review the basic formal elements of art, and use that knowledge to reverse engineer and recreate a modernist work of art. Sound familiar?

Here's how I did when trying to recreate a Bridget Riley piece, *"Cool Place"*

The Original:

![](images/pstearns/Bridget-Riley_02.jpg)

My Preproduction:

![](images/pstearns/bridget_riley_recreate_06.png)

The Step by Step breakdown of how I did it is [here](https://github.com/phillipdavidstearns/Creative-Coding-Workshops/blob/master/creative_coding_01-day2.md) along with the code in the [examples](https://github.com/phillipdavidstearns/Creative-Coding-Workshops/tree/master/examples/day_02) for Day 02.

This was a quick crack and the problem, so the code can still be refined, as well as be made to more precisely replicate Bridget's work.

1. The colors in Bridget's work skew blue. Meaning I'd have to find a way to weight my random color selection to pick more blue hues.
2. There's also a different statistical relationship between the colors are they appear than a simple random number generator can produce. Doing a brake down of each parallelogram, it's color, location on the screen and the colors of its neighbors might help me understand if there is an underlying pattern or whether the distribution of colors follows a "shape" that can be modelled with some other stochastic method.

## Friday February 22nd

I've been asked to help a creative studio generate ideas for a VR escape room experience based around the theme of cyber security.

As research I joined the folks at the studio to participate in my first escape room experience at [OM Escape](http://omescapeus.com).

![](images/pstearns/escape.png)

We completed the X room in about 50 minutes. The team included myself plus two members of the creative studio, a couple of friends from NEW INC, and a couple who were from another party.

The challenge consisted mostly of finding clues and solving puzzles to obtain combinations to unlock clues to help us progress to the escape. The difficulty increased as we progressed, but the key was to stay clam, focused, and observant.

Translating this experience into VR is really exciting, because it can open the doors to using the VR world as a portal between the physical world where the players are, and the virtual world. Clues can be placed in the physical world to help solve puzzles in the virtual world and visa versa or some mix in between.

Some themes we are considering exploring are:

* The Internet of Terrors
* Hijacked Autonomous Vehicle (in Space?)
* Nuclear Meltdown

## Monday February 18th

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

## Saturday February 16th

### Lock Picking @ NYC Resistor

![](images/pstearns/lockpicking.jpg)

I took a lock picking class at the [NYC Resistor](https://nycresistor.com) maker space in Brooklyn. NYC Resistor was started 11 years ago. It's a membership based organization but is open to the public for sharing and making twice a week, Mondays and Thursdays. Workshops on offer cover a range of different topics. This lock picking workshop was lead by Dat Phan, a friend artist and technologist.

![](images/pstearns/circuitbending.jpg)

When I started coding as part of my creative practice, I was coming from a background of hardware hacking. Circuit bending was essentially a form of reverse engineering with the goal of creative expression as opposed to creating functional devices. In the last two years, I've been working on [a project](https://open-vault.com) that revisits these roots in hacking, but is focused on network security and computer hacking.

I've attended a couple of different security and hacking related conferences. At these events there are almost always lock picking villages, places where people can learn to lock pick, or level up their skills as a way to blow off steam. I never gave them much of a thought, but after picking my first lock, I understand why it has its place as a staple of hacker conferences.

![](images/pstearns/root.png)

Picking a lock is like security hacking in many ways. There's that rush of aligning all the pins and feeling the cylinder give way and the lock spring open in your hands. "I'm in". It's the same kind of rush one gets from completing a capture the flag challenge, taking advantage of a vulnerability to gain root access on a system.

Locks, like computers are all around us. We use them without a giving second thought to how they work. When I first started learning about what was between me and the Internet, a whole new world opened up. I can't look at a WiFi access point or locks in quite the same way again.

## Tuesday February 12th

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
