# Part 1 - Triangulation

> We are going to triangulate a polygon!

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
| [My D Language Youtube Series]([https://www.youtube.com/playlist?list=PLvv0ScY6vfd8j-tlhYVPYgiIyXduu6m-L](https://www.youtube.com/playlist?list=PLvv0ScY6vfd9Fso-3cB4CGnSlW0E4btJV)) | My video series playlist for learning D |
| [D Library Reference]([https://en.cppreference.com/w/](https://dlang.org/phobos/index.html))      | Definitive, more encyclopedic guide to D standard library (less beginner focused, but excellent technically) |

## Description

We are continuing our exciting journey into the world of computational geometry! In this part we are going to triangulate a given polygon from a list of points using what is known as the 'ear clipping' algorithm.

### Some assumptions

- You can assume I'll give you a simple polygon without any edge crossings or degenerate triangles in each of the points.txt files
- You should read in the values assuming a counter clock-wise order
<!-- - A helper [./../common/include/Math.hpp](./../common/include/Math.hpp) library is provided and can be used or modified. -->
- A helper library in the '[./../common/util.d](./../common/util.d) folder is available with various math functions.
	- Note the 'common' folder is used for both parts of the assignment.
- You can modify the code however you like -- you do not have to use what I provide (but there is a constraint that you cannot use external libraries -- write the code yourself to learn!).

### Ear Clipping

For this assignment you will implement a Triangulate using ear clippling. I recommend you approach this assignment in the following order:

1. Watch this video for a high level understanding of the algorithm
	- https://www.youtube.com/watch?v=QAdfkylpYwc
2. Then try to sketch out the ordering you think will take place for the provided polygons
	- Observe that [project/points2.txt](./project/points2.txt) and [project/points3.txt](./project/points3.txt) are simpler shapes to start with.
	- The ordering of the points listed are in counter clock-wise order.
3. Then use this video to help guide you in your implementation.
	- Cite sources as always if you found this helpful (I personally think it's quite useful)
		- https://www.youtube.com/watch?v=hTJFcHutls8
	- As you proceed through this assignment, write any helper functions that you need.
		- For example, it can be helpful to write functions to 'print' the cross product, print your vertices, etc.
4. By the end, you should be able to show the triangulation of your shape.

### What does succcess look like?

Here are a few examples of triangulations -- Note there could be several 'correct' triangulations for any given shape. Note: I added some lines of code with SDL_Delay between each triangle render to draw lines -- you do not have to spend time doing this -- for your implementation I just want to see the final triangulation.

<img src="./media/points.gif" width=300px>
<img src="./media/points2.gif" width=300px>
<img src="./media/points3.gif" width=300px>

# Submission/Deliverables

### Submission

- Commit all of your files to github, including any additional files you create.
- Do not commit any binary files unless told to do so.
- Do not commit any 'data' files generated when executing a binary.

### Deliverables

- Commit your source code to this repository with your changes for Task 3.
  	- We should be able to run your project simply with `dub -- points.txt` from the project folder.
<!--	- We should be able to execute your program by running [python3 build.py](./build.py) and executing **./prog** on our systems in order to get things graded. -->
  - (No need to ever commit binary/executable files to the repository)
    	- You can run `dub clean` prior to any commits or otherwise manually remove any binaries generated before committing.

# Going Further

What is that, you finished Early? Did you enjoy this lab? Here are some (optional) ways to further this assignment.

- Try implementing another version of the triangulation and profiling your code to see if it's faster.
- Try adding more 'points.txt' files to create some cool geometry.

# F.A.Q. (Instructor Anticipated Questions)

1. Q: Can I modify your provided code?
	- A: Sure, go for it, in any way you like?
2. Q: Can I use glm or some other math library?
	- A: No, you need to practice writing code, building your own libraries, and debugging.
3. Q: Why are there all sorts of casts in D?
   	- A: D is a type safe language, and it fixes many of the improper conversions between signed and unsigned types, or other implicit conversions of different data lengths. It's the right thing to do, although sometimes you'll wonder why you cannot just simply convert an 'int' within 'size_t' (which is usually an unsigned long).

# Found a bug?

If you found a mistake (big or small, including spelling mistakes) in this lab, kindly send me an e-mail. It is not seen as nitpicky, but appreciated! (Or rather, future generations of students will appreciate it!)

- Fun fact: The famous computer scientist Donald Knuth would pay folks one $2.56 for errors in his published works. [[source](https://en.wikipedia.org/wiki/Knuth_reward_check)]
- Unfortunately, there is no monetary reward in this course :)
