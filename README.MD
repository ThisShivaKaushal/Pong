# Pong

Guys, this is my first game that I have made in Lua language using Love 2d. This is a game name **Pong**, as most of use know pong, but let me explain, **Pong** is a game for two player, and even for single, as my game contain computer matches, you have to hold the ball so it doesn't go inside your wall, by hitting the paddle.

Here's the some ScreenShots:

![preview](./screenshot1.png)
![preview](./screenshot2.png)
![preview](./screenshot3.png)

# What does it do??

Really, it waste your time. But actually it is a game, where you and your friends can do fun, and even if you are alone them you can play against computer.

# Details

It is made in 7 step but there is only 6 commits of ```main.lua``` file because i missed one. Btw 

### Commit 1

First I make the whole base, and at that time I build the platform. And a rectangle.

### Commit 2

I added the ball, basically this was a rectangle, or you can say square. And it was working. Like we can control it by paddle, like can stop by paddle.

### Commit 3

I added the score system because, without score system we cannot know whether who won or not.

### Commit 4

I changed rectangle to ball, because it looks bad beacuse it behavior is like ball but it is a square.

And also I pushed the physics of the ball in this commit, like if you push the ball like moving paddle fast then the ball direction gonna change you can test it while playing because it seems tought to explain.

### Commit 5 

I added the sounds, so it doesn't feel flat.

### Commit 6 

Now at this stage everythingis working very well, i have made a little bit of changes.

# How it works

Like this is my first building game in lua, and I also learn a lot of thinsg so let me try to explain you a lot of stuff, so you can understnad too.

 1. ```love.load``` runs when you start the game, this will only runs once, like go on 139 line, and then you will found the menu of the game.

 2. ```love.update(dt)``` this is the main stuff by which you can see the game, like runs every frame. ```dt``` is the time since the last frame, so ```speed * dt``` keeps the same on any computer, like let's suppose a pc supports only 30 fps, where other 120 fps, so for this.

 3. ```love.draw``` it runs evry frame after the update and show everythings on screen

 4. ```love.keypressed``` Most people have already understand what it is? byt let me explain you It runs anything when a key is pressed. It handles the menu and like esc part.

 These are basic stuff, and if you're making a game then, lua can explain you a lot of  function, like all the stuff happended behind the screen. And at last if you wanna to learn you can watch tutorial on **youtube** otherwise take **harvard CS50** course which is also good.

# How can you use it

Here's the step by step guide given: 

There is two step so you can run :)

1. Go on this link and play

2. This is going to be lengthy so skip it :D

# Tested

It is tested on low-end device so you don't need to worry it can work on any device smoothly if you clone this repo.

# License

It is under MIT license.
