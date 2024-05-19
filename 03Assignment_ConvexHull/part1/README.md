# Part 1 - Convex Hull 

> We are going to capture a polygon -- in wrapping paper!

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

Previously we have learned how to triangulate a polygon. Today, we are going to learn how to take an arbitrary set of vertices and create a convex hull. Our previous knowledge of triangulation can then be used to create a convex triangulated polygon. All of our algorithms are coming together!

### Some assumptions

- For this assignment, I will again give you a series of points.txt files.
- You should build the convex hull in a counter-clockwise order to follow our convention for the semester.
<!-- - A helper [./../common/include/Math.hpp](./../common/include/Math.hpp) library is provided and can be used or modified. -->
- A helper library in the '[./../common/util.d](./../common/util.d) folder is available with various math functions.
- You can modify the code however you like -- you do not have to use what I provide (but there is a constraint that you cannot use external libraries -- write the code yourself to learn!).

### Gift Wrapping

For this assignment you will implement the gift wrapping algorithm to build a convex hull. I recommend you approach this assignment in the following order:

1. Watch this video for a high level understanding of the algorithm
	- https://www.youtube.com/watch?v=YNyULRrydVI
	- Cite sources as always if you found this helpful (I personally think it's quite useful)
2. Then try to sketch out on paper how the algorithm will work with a few points.
	- Observe that [points2.txt](./points2.txt) and [points3.txt](./points3.txt) are simpler shapes to start with.
	- As you proceed through this assignment, write any helper functions that you need.
		- For example, it can be helpful to write functions to 'print' the cross product, print your vertices, etc.
4. By the end, you should be able to display the convex hull of your shape.
	- You do not have to animate the process, only display the final hull around the points.

### What does succcess look like?

Here are a few examples of the convex hulls -- Note there is only one convex hull for the given points. 

<img src="./media/points.png" width=300px>
<img src="./media/points2.png" width=300px>
<img src="./media/points3.png" width=300px>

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

- Try implementing another convex hull algorithm and profiling your code to see if it's faster.
- Try adding more 'points.txt' files to test the robustness of your algorithm.

# F.A.Q. (Instructor Anticipated Questions)

1. Q: Can I modify your provided code?
	- A: Sure, go for it, in any way you like?
2. Q: Can I use glm or some other math library?
	- A: No, you need to practice writing code, building your own libraries, and debugging.
3. Q: Can I implement quickhull for this assignment?
   	- A: Sure, but I'd recommend doing a simple 'gift wrapping' or 'jarvis march' first -- that is all that is required.

# Found a bug?

If you found a mistake (big or small, including spelling mistakes) in this lab, kindly send me an e-mail. It is not seen as nitpicky, but appreciated! (Or rather, future generations of students will appreciate it!)

- Fun fact: The famous computer scientist Donald Knuth would pay folks one $2.56 for errors in his published works. [[source](https://en.wikipedia.org/wiki/Knuth_reward_check)]
- Unfortunately, there is no monetary reward in this course :)
