# Journal Entry


## Step 1 - Record your knowledge as you build expertise.

In this section, I'd like you to record what your takeaways have been from this week. What *exactly* did you learn?

e.g. You might write about the various convex hull algorithms and the strategies used for each algorithm. What was interesting about what you learned? Can you list some facts (i.e. maybe complexity of an algorithm, or how the problem works).

This week, I learned about different algorithms for computing the convex hull of a set of 2D points, and partitioning polygons into monotone polygons. 

A polygon is considered monotone with respect to a straight line L if every line orthogonal to L intersects the polygon no more than two times. It was interesting learning about how monotone polygons are useful for triangulation, in that they can be triangulated in linear time.

An O(nlogn) triangulation method involves first sorting the vertices of a polygon by their y-coordinates, then performing trapezoidalization of the polygon with a plane sweep, then forming monotone polygons by connecting interior cusps, and then triangulating the monotone polygons.

The convex hull of a set of 2D points can be described as the shape formed by stretching a rubber band around the outermost points. 
* An O(n^4) algorithm for finding the convex hull involves testing every vertex against every other point to exclude interior points (points that fall within a triangle). 
* An O(n^3) algorithm tests for points that never appear to the left of directed edges, effectively determining all of the extreme edges. 
* An O(n^2) algorithm uses a directed edge from the lowest or leftmost point as an ‘anchor’ to find the next point that forms the smallest angle (counterclockwise) from the edge. This is known as the gift wrapping algorithm.
* There is also an O(nlogn) algorithm known as ‘quickhull’ that recursively removes n/2 interior points based on a pivot, similar to quicksort. The algorithm divides the set of points with a line segment formed by two extreme points, and eliminates points within the triangles formed by connecting the endpoints of the line with points furthest away from the line.

One thing I'd like you to also think about is the 'Graham Scan' convex hull algorithm. A copy of the paper is found here: [https://mathweb.ucsd.edu/~ronspubs/72_10_convex_hull.pdf](https://mathweb.ucsd.edu/~ronspubs/72_10_convex_hull.pdf)

The Graham Scan algorithm is an O(nlogn) algorithm for finding points on the convex hull. The algorithm works as follows:

1. Find the point P0 with the lowest y-coordinate (if multiple, the point with the lowest x-coordinate is chosen). 
2. Sort the remaining points by their polar angles in a counterclockwise direction.
3. Push the first two points P0 and P1 of the sorted list onto a stack. 
4. If the next point Pn of the sorted list is to the left of the line segment formed by the top two points on the stack, push Pn onto the stack. Otherwise, pop the top of the stack until Pn is to the left of the line segment formed by the top two points on the stack, then push Pn onto the stack.
5. Repeat step 4 for all remaining points. The resulting stack will contain the vertices on the convex hull.

[This article](https://www.dinocajic.com/grahams-scan-visually-explained/#:~:text=Graham's%20scan%20is%20a,smallest%20x%2Dvalue%20is%20chosen) is also helpful for visualizing the Graham Scan algorithm.

## Step 2 - What is the state of the art

For this section, I'd like you to do some seraching again for algorithms for convex hulls -- but this time following the paper trial of the Graham Scan algorithm..

i.e. Find papers that have been 'cited' the Graham Scan algorithm: [https://scholar.google.com/scholar?hl=en&as_sdt=0%2C40&q=an+efficient+algorithm+for+determining+the+convex+hull+of+a+finite+planar+set&btnG=](https://scholar.google.com/scholar?hl=en&as_sdt=0%2C40&q=an+efficient+algorithm+for+determining+the+convex+hull+of+a+finite+planar+set&btnG=). In particular, find papers that have been cited in the last 10 years, and preferably (though not required) from an 'ACM', or 'SIAM' conference. Just take a few notes on what you find after briefly browsing the paper.

*Record your learnings here*

### Notes

The grading of this is a completion exercise. As we proceed further through the semester you will eventually do a more formal writeup as we become more familiar with computational geometry.
