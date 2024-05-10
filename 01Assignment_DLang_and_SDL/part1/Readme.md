# Assignment - D

> "It's time to learn a new language."

This task has nothing to do with geometry -- but we will need to know how to use the language and get comfortable navigating the language a bit.

# Resources to help

Provided below are a list of curated resources to help you complete the task(s) below. Consult them (read them, or do ctrl+f for keywords) if you get stuck.

1. https://tour.dlang.org/
	- The D Language Tour
2. https://dlang.org/phobos/index.html
	- The Phobos Runtime Library (i.e. standard library of code)
3. https://www.youtube.com/playlist?list=PLvv0ScY6vfd9Fso-3cB4CGnSlW0E4btJV
	- My video series on the D Programming Language -- over time growing!

## Description

Your task for this assignment is to spend time getting acquainted to the D language.  

It is nice sometimes to start a semester and sit down and try to learn a technology or langauge properly, and that is the goal of this first assignment. It's the first step we need to take to move onto more interesting assignments

**Note:** I don't care what IDE or text editor you use in this course. I typically will use VIM, though you might find other nice tools.

# Task 1

For task 1, I want you to go through the [dlang tour](https://tour.dlang.org/) and write at least 5 different D programs. 

- You will create these in each of the exercises in the [./exercises](./exercises) folder. 
- I recommend you choose topics such as: arrays, slices, associative arrays, classes, and templates.
	- Some of these topics may be more or less familiar to you, so choose as you like.
	- Your samples need not be long (just a few lines), but again just showing that you explored a feature.
		- i.e. Your samples should be more than just printing "hello world".
		- e.g. Try creating a small guessing game where you try to guess a randomly generated number between 1 and 10.
  		- e.g. Try printing out instead the first 20 fibonacci in a string that is generated at compile-time
		- e.g. Try concatenating two dynamic arrays of values and sorting the values and filtering out odd numbers.
    			- I'd recommend using the standard library and universal function call syntax (in this example, you can probably write this in one line of code).
  		- e.g. Try writing a program that in a list of words and definitions (i.e. a dictionary) and stores them.
  			- Have an interactive prompt to either add a word, display a words list, and then display the definition of a known word if it exists.
	- Have fun -- this is your chance to explore D!

# Task 2

You're given the following two files: [./src/cars.d](./src/cars.d) and [./data/data.json](./data/data.json).

- Write a program that prints out all of the cars that have four doors.
	- This should be a relatively short exercise, but I want you to start exploring some of the APIs.
	- We'll be working with data in this course, so take time to explore some of the libraries (like std.json, std.csv, curl, etc.) that are available.

# Submission/Deliverables

### Submission

- Commit all of your files to github, including any additional files you create.
- Do not commit any binary files unless told to do so.
- Do not commit any 'data' files generated when executing a binary.

### Deliverables

- Commit five working exercises in [./exercises](./exercises)
- Commit a working [./src/cars.d](./src/cars.d) file.

# Going Further

An optional task(if any) that will reinforce your learning throughout the semester--this is not graded.

1. Try building a data structure -- we'll be doing so soon!

# F.A.Q. (Instructor Anticipated Questions)

1. Q: Which IDE should I be using in this class?
	- A: Use whatever IDE you want. At some point you will have to use tools on the command-line, but otherwise I do not care if you use VIM, Visual Studio, XCode, QT, etc. If you use a less popular tool, the course staff may have to take some additional time to learn (as well as your future team members!)

