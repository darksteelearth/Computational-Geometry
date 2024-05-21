# Journal Entry

Part of being a researcher is being a good note taker of what you learn, and surveying what work has been done by others. Ultimately this course will culminate into a final project in the geometry domain, and I'd like you to start thinking and exploring early on.

## Step 1 - Record your knowledge as you build expertise.

In this section, I'd like you to record what your takeaways have been from this week. What *exactly* did you learn?

e.g. You might write about the art gallery theoreom or triangulation here. What was interesting about what you learned? Can you list some facts (i.e. maybe complexity of an algorithm, or how the problem works).

This week, I learned about the art gallery theorem and the concept of triangulation for simple polygons. The art gallery theorem aims to find the minimum number of stationary guards needed to guard every area of an art gallery, which is a simple polygon. It was interesting to learn about Fisk’s proof for this problem, involving triangulating the polygon and 3-coloring the graph. Triangulating the polygon divides it into n-2 triangles and n-3 diagonals. When each triangle is 3-colored, the color with the minimum number of vertices forms the most optimal guard set having no more than floor(n/3) guards.

One thing I'd like you to also think about is the 'isLeft' function in this part0 demo code. The given function 'works', but how? How would you explain it to someone so that they could have intuition about telling if a point is to the 'left' of a line segment.

The given isLeft function works by first computing the 2D cross product of vectors ab and P2a, where a and b represent the endpoints of a line segment, and P2 represents the position of the mouse. If the sign of the result is positive, P2 is to the left of the line segment (outside of the triangle), and if the sign is negative, P2 is to the right of the line segment (inside the triangle). One way to intuitively explain this is to imagine the line segment as the y-axis, and P2 as a point to the left or right of the axis. In the demo, you can tilt your head in a counterclockwise direction to orient the line segments of the triangle vertically, which makes it easier to visualize whether or not the mouse is to the left or right of a line segment.

## Step 2 - What is the state of the art

For this section, I'd like you to do some searching for 'triangulation' (or adjacent items) as related to computational geometry. Search the web (google scholar, YouTube, Game Developer Conference Talks, SIGGRAPH, etc.) and try to find work related to 'triangulation' of geometry. Write a few sentences/paragraphs about what you have learned here.

Triangulation of polygons is useful and applicable across many fields. An example of state-of-the-art work involving triangulation can be found in the creation of 3D city models. These are central to software such as [azul](https://github.com/tudelft3d/azul), and have applications ranging from infrastructure planning to simulation of urban environments in video games. azul uses Delaunay triangulation, which is another way of triangulating a polygon under the constraint that every circumcircle for each triangle does not contain any points. This is useful as it maximizes the smallest angles of the triangles, resulting in a more uniform triangulation.

[Source](https://doi.org/10.1111/tgis.12673)

### Notes

The grading of this is a completion exercise. As we proceed further through the semester you will eventually do a more formal writeup as we become more familiar with computational geometry.

### Need Help?

Doing a quick search around I found these resources.

- [Triangulate in Blender](https://docs.blender.org/manual/en/latest/modeling/modifiers/generate/triangulate.html)
  - [Why you should triangulate your game assets](https://www.youtube.com/watch?v=6oY_Ogj9Gh0)
- [Quad Mesh Simplification in Frostbite](https://www.youtube.com/watch?v=vBJcdClynFE&)
- [n log n worst case triangulation](https://gamma.cs.unc.edu/SEIDEL/)
- [Google Scholar Query for work since 2014](https://scholar.google.com/scholar?q=triangulation+of+polygons&hl=en&as_sdt=0%2C40&as_ylo=2014&as_yhi=)
