# Part 1 - Blender3D 

> Blender3D 

## Implementation Logistics

- You may use whatever operating system, IDE, or tools for completing this lab/assignment.
	- However, my instructions will usually be using the command-line, and that is what I will most easily be able to assist you with.
- In the future there may be restrictions, so please review the logistics each time.

# Resources to help

Some additional resources to help you through this lab assignment

| Blender3D Resources                                    | Description                       |
| --------------------------------------------------    | --------------------------------- |
| [Blender Python Tutorial : An Introduction to Scripting](https://www.youtube.com/watch?v=cyt0O7saU4Q) | Brief introduction to scripting in Blender3D   |
| [Blender Python - Scripting Series](https://www.youtube.com/playlist?list=PLFtLHTf5bnym_wk4DcYIMq1DkjqB7kDb-) | A full playlist on scripting in Blender3D   |
| [Blender: Python Scripting](https://www.linkedin.com/learning/blender-python-scripting/auto-running-scripts)         | A nice linkedin learning course available through your University login |


## Description

So far in this course we've learned about quite a few different geometry algorithms. But I will admit -- it's quite fun if you can more quickly prototype and play a bit with the geomtry (and visualize it). That's where the Blender3D comes in. Blender3D is a very powerful modeling tool, and behind the C++ implementation, the developers have exposed the functionality through the Python scripting language.

For this assignment, your goal will be to implement a script in Blender3D to solve some computational geometry problem. We can really think of Blender3D for instance as a 'playground' for how to work with vertices, edges, and faces. So your goal is to think about a tool or script that you could build that might help or do something interesting in Blender3D.

### Supplemental resources

For this assignment, please see the resources above for getting started with Blender3D scripting. These are the best curated resources currently available that I could find to help you get started.

Some example projects that may be interesting:
- (Easy) Write a script that procedurally generates a series of objects in an intersting pattern.
- (Easy) Write a script that generates a shape procedurally.
- (Easy) Write a script that calls a series of other Blender3D commands to model an object.
- (Easy to Medium) Create a bounding box around an object
- (Medium to hard) Create a 3d convex hull around an object using a 'gift-wrapping' like algorithm. 
- (Medium to hard) Perform a mesh decimation (using vertex clustering) by dividing an object into a grid, and reducing the number of vertices in half.

### Final Result

For this assignment, you need only add a 'script.py' file that can be run in Blender3D. If you have more instructions regarding setup (e.g. you build a blender add-on) then please provide those on the readme page.

# Submission/Deliverables

### Submission

- Commit all of your files to github, including any additional files you create.
- Do not commit any binary files unless told to do so.
- Do not commit any 'data' files generated when executing a binary.

### Deliverables

- Commit your source code to this repository with your changes.
  - (No need to ever commit binary/executable files to the repository)

# Going Further

What is that, you finished Early? Did you enjoy this lab? Here are some (optional) ways to further this assignment.

- Try looking at how to build your script into an add-on package that can be easily installed.
- Try reading about the core DNA data structures in Blender3D.
- Try compiling Blender3D from source (note: You will likely need a modern C++ compiler and CMake).

# F.A.Q. (Instructor Anticipated Questions)

1. Q: Can I modify your provided code?
	- A: Sure, modify any code provided in class.

# Found a bug?

If you found a mistake (big or small, including spelling mistakes) in this lab, kindly send me an e-mail. It is not seen as nitpicky, but appreciated! (Or rather, future generations of students will appreciate it!)

- Fun fact: The famous computer scientist Donald Knuth would pay folks one $2.56 for errors in his published works. [[source](https://en.wikipedia.org/wiki/Knuth_reward_check)]
- Unfortunately, there is no monetary reward in this course :)
