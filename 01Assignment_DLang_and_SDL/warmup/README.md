# Warmup

> "Getting acquainted with your ecosystem"

I remember one of my first days of work at Intel. The entire day was spent getting my Integrated Development Environment (IDE) setup, installing software, installing libraries and Application Programming Interfaces(APIs), and getting acquainted with a new software ecosystem. It can be slightly overwhelming at first, but eventually you settle into your environment, and having a good environment and tools can increase your productivity later on.

For your first warmup exercise, you will be getting acquainted with part of your environment: DLang.

# Implementation Logistics

- You may use whatever operating system, IDE, or tools for completing this assignment.
	- However, my instructions will usually be using the command-line, and that is what I will most easily be able to assist you with.
- In the future there may be restrictions, so please review the logistics each time.

# Resources to help

Provided below are a list of curated resources to help you complete the tasks below. Consult them (read them, or do ctrl+f for keywords) if you get stuck.

1. https://tour.dlang.org/
	- A great introduction to the D programming language one lesson at a time.
2. https://dlang.org/phobos/index.html
	- A more complete guide to the Phobos standard library. You'll find lots of useful videos there!
3. https://www.youtube.com/playlist?list=PLvv0ScY6vfd9Fso-3cB4CGnSlW0E4btJV
	- My video series on the D Programming Language -- over time growing!
4. My introduction to git and github in 23 minutes (useful for this course)
	- https://www.youtube.com/watch?v=PgNTp71sl0I
5. My Git Beginner Masterclas
	- https://www.youtube.com/watch?v=HlYJpuwaXiE
6. More Git videos: 
	- A Useful playlist of git tutorials.
		- https://www.youtube.com/watch?v=3RjQznt-8kE&list=PL4cUxeGkcC9goXbgTDQ0n_4TBzOO0ocPR
	- Tutorial on creating branches 
		- https://www.youtube.com/watch?v=QV0kVNvkMxc
	- Tutorial on merging branches 
		- https://www.youtube.com/watch?v=XX-Kct0PfFc
	- Moving branches upstream: 
		- https://www.git-tower.com/learn/git/faq/set-upstream

# Task 0 - Installing the DMD compiler.

In order to get started in this course, we are going to need a compiler that can understand D code.

- Search on the web for "DMD compiler download" or directly visit: https://dlang.org/download.html
- While there are several compilers, I'll recommend DMD for this course. If you later want to use LDC or GDC you are welcome to try those out.
	- Note: For mac users, LDC2 seems to be the best option if you're on the Apple Silicon (i.e. M1/M2/M3/M4/etc.).
   	- See my DLang  
- Note: I **strongly recommend working on linux** in this course as that is what I will be using.
	- (You can install a virtual machine as described in [./../../VirtualMachines](./../../VirtualMachines))
   	- Dual booting your system is another option.
   	- Note: You can use WSL2, but generally speaking, a full linux environment works the best -- WSL2 may have issues in some cases drawing graphics.

Once you have successfully installed the DMD (or LDC) compiler, try it out on the terminal.

- Modify the called [main.d](./main.d) 
- ```d
	import std.stdio;
	
	void main(){
		writeln("Hello, the compiler works");	
	}
	```
- Try to then run with either:
	- `dmd main.d -of=prog` (Note windows users may need to type: `-of=prog.exe`)
		- Then type: `./prog` (Note windows uses can type `prog.exe`)
	- `rdmd main.d`

- If you see "Hello, the compiler works" in your terminal, you should be all set.

# Submission/Deliverables

### Submission

- Commit the [main.d](./main.d) file with your hello world example.
- Do not commit any binary files(e.g. prog, prog.o, or prog.exe) unless told to do so.
- Do not commit any 'data' files generated when executing a binary.

# Going Further

An optional task(if any) that will reinforce your learning throughout the semester--this is not graded.

1. N/A

# F.A.Q. (Instructor Anticipated Questions)

- Q. I cannot get DMD or LDC2 installed?
	- A: Check the D language playlist or come to office hours.

# Found a bug?

If you found a mistake (big or small, including spelling mistakes) in this lab, kindly send me an e-mail. It is not seen as nitpicky, but appreciated! (Or rather, future generations of students will appreciate it!)

- Fun fact: The famous computer scientist Donald Knuth would pay folks one $2.56 for errors in his published works. [[source](https://en.wikipedia.org/wiki/Knuth_reward_check)]
- Unfortunately, there is no monetary reward in this course :)
