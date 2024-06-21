# Journal Entry


## Step 1 - Record your knowledge as you build expertise.

In this section, I'd like you to record what your takeaways have been from this week. What *exactly* did you learn?

e.g. You might write about the various path finding algorithms -- specifically A*. What was interesting about what you learned? Can you list some facts (i.e. maybe complexity of an algorithm, or how the problem works).

This week, I learned about pathfinding algorithms such as Dijkstra’s algorithm and A* search. A* is an improvement to Dijkstra’s algorithm for the single, shortest path from a start to an end goal. Unlike Dijkstra’s algorithm, which finds all shortest paths from a starting node and only considers the most optimal paths to the current node, A* works by searching neighbor nodes with the lowest f-scores, which are calculated for each neighbor by adding the local cost of reaching this node with a heuristic. The heuristic is an estimate of how far a node is from the goal, and is commonly calculated with the Euclidean distance or the Manhattan distance depending on whether movement in all directions is permitted on the graph.

## Step 2 - Researching 

For this section, I'd like you to reflect a little bit on related algorithms. Take a look at the D-star algorithm here: https://en.wikipedia.org/wiki/D*

Respond to the following:

*Summarize the D-star algorithm briefly in a few sentences*

The D* algorithm is an incremental pathfinding algorithm that  finds the shortest path from a start to an end goal for dynamically changing graphs. When the graph changes, the algorithm reevaluates the costs of the affected nodes, marking them as either ‘raised’ or ‘lowered’, and propagates the changes to all descendants of the nodes to replan the path. The search stops when the next node is the start node, and the final path is found by following the backpointers leading to the target.

Respond to the following:

*How is the D-star algorithm different from A-star, or if you answered that in your summary, are there other improvements or use cases you think could be added to this algorithm?*

The D-star algorithm is different from A-star because it dynamically replans its path as it encounters new obstacles. Another difference is that the D-star algorithm begins searching backwards from the goal, whereas the A-star algorithm begins searching from the starting node. The D-star algorithm is more efficient than repeated A-star searches because it retains knowledge of previous searches, recalculating only the parts of the path affected by changes in the graph.

### Notes

The grading of this is a completion exercise. As we proceed further through the semester you will eventually do a more formal writeup as we become more familiar with computational geometry.
