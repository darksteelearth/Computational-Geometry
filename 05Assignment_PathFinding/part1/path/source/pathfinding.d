module pathfinding;

// Third party and dependency imports
import bindbc.sdl;

import std.stdio;
import std.container;
import std.math;

// A node structure for each node in the A* graph search.
// Calling this a 'node' is accurate, but we might more generally
// think of this as a 'waypoint' in an API like an a game for instance.
// For simplicity, we can assume our node otherwise is positioned in
// a grid for this assignment otherwise.
struct Node{
    // Position grid
    int x;
    int y;
    // Size of the node in pixels
	int mCellSize = 16;
    // neighbors which are adjacent to the current node
    bool[Node*] mAdjacentNeighbors;
    // Properties of node
    // Is the node considered an obstacle
    bool mIsObstacle = false; 
    int  mValue = 0;

    // Specific to A* we need to keep track of the localScore, globalScore, and our parent
    // What is the 'parent' of the node (i.e. 'camefrom')
    Node* mParent = null;
    // globalScore
    float globalScore = 99999999.0f;
    float localScore  = 99999999.0f;

    // Construct a new node
    this(int xIndex, int yIndex){
        x = xIndex;
        y = yIndex; 
    }

    // Store a pointer to the neighbors of this node
    void AddNeighbor(Node* neighbor){
        // If we are an obstacle, cannot add neighbors
        if(mIsObstacle==true){
            return;
        }

        // Cannot add a neighbor as an obstacle
        if(neighbor.mIsObstacle==false){
            mAdjacentNeighbors[neighbor] = true;
        }
    }

    // Draw a single 'Node'
    void Draw(SDL_Renderer* renderer) const{
        // Create an SDL Rectangle
        SDL_Rect r;
        r.x = x*mCellSize;
        r.y = y*mCellSize;
        r.w = mCellSize;
        r.h = mCellSize;	

        // Draw our node
        if(0==mValue){
            SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);
            SDL_RenderDrawRect(renderer,&r);
        }
        // Draw different states of the node 
        if(1==mValue){ // obstacle
            SDL_SetRenderDrawColor(renderer,160,32,32,SDL_ALPHA_OPAQUE);	
            SDL_RenderFillRect(renderer,&r);
        }
        if(2==mValue){ // start
            SDL_SetRenderDrawColor(renderer,32,255,32,SDL_ALPHA_OPAQUE);	
            SDL_RenderFillRect(renderer,&r);
        }
        if(3==mValue){ // goal
            SDL_SetRenderDrawColor(renderer,0,0,255,SDL_ALPHA_OPAQUE);	
            SDL_RenderFillRect(renderer,&r);
        }
    }

    // Render all of the neighbors
    void HighlightNeighbors(SDL_Renderer* renderer) const{
        foreach(ref elements; mAdjacentNeighbors.keys()){
            SDL_Rect r;
            r.x = elements.x*elements.mCellSize;
            r.y = elements.y*elements.mCellSize;
            r.w = elements.mCellSize;
            r.h = elements.mCellSize;	
            SDL_SetRenderDrawColor(renderer,192,0,192,SDL_ALPHA_OPAQUE);	
            SDL_RenderDrawRect(renderer,&r);
        }
    }
};

// Helper method to calculate the Manhattan distance between two points
float distance(int x1, int y1, int x2, int y2) {
    return abs(x2 - x1) + abs(y2 - y1);
}

// Helper method to compare the global scores of two nodes. 
// Ties are broken by comparing distances of both nodes from the goal.
int compareNodes(const ref Node a, const ref Node b, int goalX, int goalY)
{
    if (a.globalScore < b.globalScore)
    {
        return 1;
    }

    if (a.globalScore == b.globalScore)
    {
        float distA = distance(a.x, a.y, goalX, goalY);
        float distB = distance(b.x, b.y, goalX, goalY);

        if (distA <= distB)
        {
            return 1;
        }
    }

    return 0;
}

// Grid for drawing the graph
struct Grid{
	int mXDimensions =40;
	int mYDimensions =30;
	int mCellSize    =16;

	// A vector of all of the nodes in our graph 
    Node[] mConnectivityMatrix;

	// Constructor for the grid
    // This consists of setting up several rows and columns for each of our nodes
    // We will also build in any obstacles for the purpose of this here
	this(int _x, int _y) {
            mXDimensions = _x;
            mYDimensions = _y;
			// Allocate memory for the grid
			// Set every cell to 0 by default
            // Observe that I construct the 'row' first here
			for(int j=0; j < mYDimensions; j++){
			    for(int i=0; i < mXDimensions; i++){
					mConnectivityMatrix ~= Node(i,j);
				}
			}
			// Somewhat arbitrary way to set some cells to 'obstacles'
			for(int i=4; i < mXDimensions; i+=4){
				for(int j=4; j < mYDimensions; j+=4){
					SetCell(i,j,1);
				}
			}
            // Add references to each of the neighbors
			for(int y=0; y < mYDimensions; y++){
			    for(int x=0; x < mXDimensions; x++){

                    Node* current = GetNodePointer(x,y);
                    if(x-1 > -1)
    					current.AddNeighbor(GetNodePointer(x-1,y));
                    if(x+1 <= mXDimensions-1)
    					current.AddNeighbor(GetNodePointer(x+1,y));
                    if(y-1 > -1)
    					current.AddNeighbor(GetNodePointer(x,y-1));
                    if(y+1 <= mYDimensions-1)
    				    current.AddNeighbor(GetNodePointer(x,y+1));
				}
			}
	}

    // Retrieve a mutable reference to a node
    Node GetNodeReference(int x, int y){
        return mConnectivityMatrix[y*mXDimensions+x];
    }

    Node* GetNodePointer(int x, int y) {
        return &mConnectivityMatrix[y*mXDimensions+x];
    }

	// Set a cell value
	int GetCellValue(int x, int y) const{
		return mConnectivityMatrix[y*mXDimensions+x].mValue;
	}

	// Modify a cell's value
    // Note: We have a special state of '1' for obstacles
    // Note: Design can be improved with an 'enum class'
	void SetCell(int x, int y, int value){
        if(value==1){
    		mConnectivityMatrix[y*mXDimensions+x].mIsObstacle = true;    
        }
		mConnectivityMatrix[y*mXDimensions+x].mValue = value;
	}

    // This helper function merely highlights the neighboring cells based on the 
    // mouse position. It is useful to see that the adjacency data is being correctly
    // populated.
    void DrawNeighbors(SDL_Renderer* renderer,int mouseX, int mouseY){
        int xCell = mouseX / mCellSize;	
        int yCell = mouseY / mCellSize;	
        if (yCell >= 0 && yCell < mYDimensions){
            if (xCell >= 0 && xCell < mXDimensions){
                GetNodeReference(xCell,yCell).HighlightNeighbors(renderer);
            }
        }
    }

    // Helper method to clear the existing path on the grid
    void resetGrid()
    {
        foreach (ref node; mConnectivityMatrix)
        {
            node.mParent = null;
            node.globalScore = 99999999.0f;
            node.localScore = 99999999.0f;
            if (node.mValue == 3 || node.mValue == 2)
            {
                node.mValue = 0;
            }
        }
    }

	// Set the goal for A* algorithm to run
	void SetGoal(int mouseX, int mouseY){
        resetGrid();
        // Determine the X and Y Cell that was clicked
        int xCell = mouseX / mCellSize;	
        int yCell = mouseY / mCellSize;	
        writeln(xCell,"," , yCell);;

        // Prevent setting a goal outside of the window bounds, which can happen when dragging the mouse
        if (xCell >= mXDimensions || yCell >= mYDimensions || xCell < 0 || yCell < 0) 
        {
            return;
        }
        
        // Set the new goal state
        // Note: The goal cannot be an obstacle
        if(1 != GetCellValue(xCell,yCell)){
            // Starting position is always the 0th cell for this simulation
            SetCell(0,0,3);
            // Set the goal to a selected cell
            SetCell(xCell,yCell,2);
        }
        // Run A*
        RunAStar(0,0,xCell,yCell);
	}


	// TODO: Implement the A* path finding algorithm on the grid from 
	// 			 a start to a finish
	void RunAStar(int startX, int startY, int goalX, int goalY)
    {
        Node* start = GetNodePointer(startX, startY);
        Node* goal = GetNodePointer(goalX, goalY);

        // Note: You're welcome to implement this as you like
        //       A priority queue may be useful, but you can also use vectors, lists, sets, etc.

        if (goal.mValue == 1)
        { // If the goal is an obstacle
            writeln("No path found.");
            return;
        }

        auto openList = redBlackTree!((a, b) => compareNodes(a, b, goalX, goalY), Node);
        bool[Node] closedList;

        start.localScore = 0;
        start.globalScore = distance(startX, startY, goalX, goalY);
        openList.insert(*start);

        while (!openList.empty)
        {
            // Retrieve the node with the lowest global score
            Node* curr = GetNodePointer(openList.front.x, openList.front.y);

            if (curr.x == goal.x && curr.y == goal.y) // The path has been found
            {
                drawPath(goal);
                return;
            }

            openList.removeFront();
            closedList[*curr] = true;

            foreach (neighbor; curr.mAdjacentNeighbors.keys())
            {
                Node* node = GetNodePointer(neighbor.x, neighbor.y);

                if (*node in closedList)
                {
                    continue;
                }

                float newLocalScore = curr.localScore + 1;

                if (newLocalScore < node.localScore)
                {
                    node.mParent = curr;
                    node.localScore = newLocalScore;
                    float heuristic = distance(node.x, node.y, goal.x, goal.y);
                    node.globalScore = newLocalScore + heuristic;

                    if (!(*node in openList))
                    {
                        openList.insert(*node);
                    }
                }
            }
        }

        writeln("No path found.");
    }

    // Helper method to visualize the path from the start to the goal
    void drawPath(Node* goal)
    {
        Node* curr = goal;
        while (curr)
        {
            curr.mValue = 3;
            curr = curr.mParent;
        }
    }

	// Draw a square grid
    // This function is somewhat trivial because we can just loop through
    // the entire vector with each of our nodes. The nodes themselves store
    // the positions. 
    // Note: I still iterate through in a 'grid like' manner if the cells were
    //       to overlap in some meaningful way.
	void DrawAGrid(SDL_Renderer* renderer){
		for(int x=0; x < mXDimensions; x++){
			for(int y=0; y < mYDimensions; y++){
                mConnectivityMatrix[y*mXDimensions+x].Draw(renderer);
			}			
		}
	}
}
