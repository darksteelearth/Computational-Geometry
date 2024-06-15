# Part 1 - A* Algorithm 

> Motion Planning 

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

| C++ related links                                   | Description                       |
| --------------------------------------------------  | --------------------------------- |
| [My C++ Youtube Series](https://www.youtube.com/playlist?list=PLvv0ScY6vfd8j-tlhYVPYgiIyXduu6m-L) | My video series playlist for learning C++ |
| [cppreference](https://en.cppreference.com/w/)      | Definitive, more encyclopedic guide to C++ (less beginner focused, but excellent technically) |
| [cplusplus.com](http://www.cplusplus.com)           | Nice website with examples and tutorials geared more for beginners, reference has lots of examples, and the tutorial page is a great starting point |
| [learncpp.com](https://www.learncpp.com/)           | Handy page for learning C++ in tutorial form   |

## Description

We have learned about how to triangulate polygons in this course in different manners. We are now going to look at a fundamental problem in motion planning -- graph search. The graph search in this particular assignment is going to use the A * (A-star) algorithm, which is a single-source shortest path algorithm (i.e. A-star finds the shortest path from a start goal to an end goal).

### Some assumptions

- For this assignment, I will provide an example 'grid' generated in `pathfinding.d` for which you will navigate using the A-star algorithm.
- You should implement the A-star algorithm within the grid, such that clicking in a cell, will find the shortest path to that destination.
	- Note the 'common' folder is shared for both parts of the assignment.
- You can modify the code however you like -- you do not have to use what I provide (but there is a constraint that you cannot use external libraries -- write the code yourself to learn!).
    - i.e. You may find it is useful to see what I have done in pathfinding.d, but it may be easier to otherwise build a program where I can click on a cell and see the path in a grid with a few obstacles.

### Supplemental resources

For this assignment, you will be free to modify the code as you see fit. Your **Goal** is to produce something similar to the videos below (i.e. being able to find a start and end path between two destinations).

In order to assist you, I have curated a few resources that I think are useful in understanding A-star. There are actually quite a few examples online, so feel free to reference from them so long as you cite them in the readme.

- Path Finding Algorithms
	- [A* Pathfinding Algorithm (Coding Challenge 51 - Part 1)](https://www.youtube.com/watch?v=aKYlikFAV4k)
	- [Path Planning - A* (A-Star)](https://www.youtube.com/watch?v=icZj67PTFhc)
- General Dlang programming
	- You may find rbtree as a useful set: https://dlang.org/phobos/std_container.html
	- Otherwise, you can use an assoctive array (i.e. dictionary of bool) to use as a set as well: https://dlang.org/spec/hash-map.html

### Final Result

Your final result should look something like this. 

- Note: That you only have to visualize the final path, but it may be useful to highlight nodes that have been 'checked' (i.e. in the closed set).
- Note: You can generate random obstacles, but I'd recommend an 'evenly' spaced grid as I have provided to ensure there is a path to the final destination.

<img src="./media/Astarpathfinding.gif">

# Submission/Deliverables

### Submission

- Commit all of your files to github, including any additional files you create.
- Do not commit any binary files unless told to do so.
- Do not commit any 'data' files generated when executing a binary.

### Deliverables

- Commit your source code to this repository with your changes.
  	- We should be able to run your project simply with `dub` from the project folder.
  - (No need to ever commit binary/executable files to the repository)
    	- You can run `dub clean` prior to any commits or otherwise manually remove any binaries generated before committing.
  - (No need to ever commit binary/executable files to the repository)

# Going Further

What is that, you finished Early? Did you enjoy this lab? Here are some (optional) ways to further this assignment.

- Try to time the A-star algorithm.
- If you have time try implementing Dijkstra's algorithm and compare the speed between the path finding algorithm.

# F.A.Q. (Instructor Anticipated Questions)

1. Q: Can I modify your provided code?
	- A: Sure, go for it, in any way you like?
2. Q: Can I use glm or some other math library?
	- A: No, you need to practice writing code, building your own libraries, and debugging.

# Found a bug?

If you found a mistake (big or small, including spelling mistakes) in this lab, kindly send me an e-mail. It is not seen as nitpicky, but appreciated! (Or rather, future generations of students will appreciate it!)

- Fun fact: The famous computer scientist Donald Knuth would pay folks one $2.56 for errors in his published works. [[source](https://en.wikipedia.org/wiki/Knuth_reward_check)]
- Unfortunately, there is no monetary reward in this course :)
