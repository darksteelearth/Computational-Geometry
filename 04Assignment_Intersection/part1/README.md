# Part 1 - Intersections 

> Testing for collisions with different geometric primitives!

## Implementation Logistics

- You may use whatever operating system, IDE, or tools for completing this lab/assignment.
	- However, my instructions will usually be using the command-line, and that is what I will most easily be able to assist you with.
- In the future there may be restrictions, so please review the logistics each time.

# Resources to help

Some additional resources to help you through this lab assignment

| SDL2 related links                                    | Description                       |
| --------------------------------------------------    | --------------------------------- |
| [SDL API Wiki](https://wiki.libsdl.org/APIByCategory) | Useful guide to all things SDL2   |
| [My SDL Youtube Playlist](https://www.youtube.com/playlist?list=PLvv0ScY6vfd-p1gSnbQhY7vMe2rng0IL0) | My Guide for using SDL in video form.   |
| [Lazy Foo](http://lazyfoo.net/tutorials/SDL/)         | Great page with written tutorials for learning SDL2. Helpful setup tutorials for each platform. |

| D related links                                   | Description                       |
| --------------------------------------------------  | --------------------------------- |
| [My D Language Youtube Series](https://www.youtube.com/playlist?list=PLvv0ScY6vfd9Fso-3cB4CGnSlW0E4btJV) | My video series playlist for learning D |
| [D Library Reference](https://dlang.org/phobos/index.html)      | Definitive, more encyclopedic guide to D standard library (less beginner focused, but excellent technically) |

## Description

Previously we have computed a 'convex hull' which is a simplified convex polygon 'shell' of an object or more complex polygon. This idea is very convenient for us to otherwise start working on collisions.

For this assignment, we are going to implement a few simple collision algorithms. These can be building blocks for your projects later on in the semester.

### Some assumptions

- You are welcome to write any helper functions that you deem necessary
- A helper library in the '[./../common/util.d](./../common/util.d) folder is available with various math functions.
- You can modify the code however you like -- you do not have to use what I provide (but there is a constraint that you cannot use external libraries -- write the code yourself to learn!).

### Task 1 - Points and AABB

For this task  you are going to implement AABB collision between rectangles and a 'point in rectangle' test as well.

You will run the following command to 'test' in dub
`dub -b unittest`

The implementation can be completed in the tests.d file completely.

Part of the point of this task is to show you:

1. How to write unit tests in the D language
2. The importance of testing in geometry libraries
3. That the geometry or 'collision' detection is separated from the graphics -- even though we often think of them as visual systems that work together.

A useful reference for AABB collision is found here: https://learnopengl.com/In-Practice/2D-Game/Collisions/Collision-detection

### Task 2 - Line intersection

For this task you will work in the 'line_intersect' folder and simply run `dub`.

Your goal will be to visualize the intersection of two lines. 

If you'd like, you can restrict the collision to the actual segment.

### What does succcess look like?

For the first portion, I merely just need to see that the unit tests pass

<img src="./media/tests.png" width=300px>

For the line intersection, it should look something like this. 

<img src="./media/intersection.gif" width=300px>

# Submission/Deliverables

### Submission

- Commit all of your files to github, including any additional files you create.
  	- We should be able to run your project simply with `dub -- points.txt` from the project folder. 
- (No need to ever commit binary/executable files to the repository)
	- You can run `dub clean` prior to any commits or otherwise manually remove any binaries generated before committing.
- Do not commit any 'data' files generated when executing a binary.

### Deliverables

- Commit your source code to this repository with your changes for Task 3.
	- We should be able to execute your program by running [python3 build.py](./build.py) and executing **./prog** on our systems in order to get things graded.
  - (No need to ever commit binary/executable files to the repository)

# Going Further

What is that, you finished Early? Did you enjoy this lab? Here are some (optional) ways to further this assignment.

- This task should not be particularly long, but you otherwise might want to think about how you could extend your API, and return intersting data (e.g. the size of the rectangle for the AABB intersection).
- Try adding a shape with multiple segments and visualizing all of the points that intersect

# F.A.Q. (Instructor Anticipated Questions)

1. Q: Can I modify your provided code?
	- A: Sure, go for it, in any way you like?
2. Q: Can I use glm or some other math library?
	- A: No, you need to practice writing code, building your own libraries, and debugging.

# Found a bug?

If you found a mistake (big or small, including spelling mistakes) in this lab, kindly send me an e-mail. It is not seen as nitpicky, but appreciated! (Or rather, future generations of students will appreciate it!)

- Fun fact: The famous computer scientist Donald Knuth would pay folks one $2.56 for errors in his published works. [[source](https://en.wikipedia.org/wiki/Knuth_reward_check)]
- Unfortunately, there is no monetary reward in this course :)
