module main;

// D standard library imports
import std.stdio;
// Third party and dependency imports
import bindbc.sdl;
// Imports from our project
import app;
// NOTE: This is found from 'importPaths' in dub relative to this directory. We then use the file directory structure to find the util.d which resides in 'common'
import util; 


// One global application
App myApp;

// One global set of vertices
Vector2f[] vertices;

/// Static module level constructor to create an app
shared static this(){
    myApp = App(640,480,"D Geometry App");

}

// Helper funtion for loading vertices from a file
Vector2f[] LoadVerticesFromFile(string filename){
    Vector2f[] vertices;
    bool firstRead=true;
    File fs = File(filename);

    int segs;
    while(!fs.eof()){
        int x,y;
        if(firstRead){
            fs.readf!"%d\n"(segs);
            firstRead = false;
        }else{
            fs.readf!"%d %d\n"(x, y);
            if(segs>0){
                vertices~= Vector2f(x,y);
                segs--;
            }
            writeln("Read in: ", x, ",", y);
        }
    }

    return vertices;
}




// Optional helper function you can implement to find an 'extreme'.
size_t FindIndexOfLeftMostPoint(Vector2f[] vertices){
   int minXIndex = 0;

   return minXIndex;
}

// Can be a helpful way to store orientaiton
enum ORIENTATION{COLLINEAR, CLOCKWISE, COUNTERCLOCKWISE};

// Another suggested helper function you could implement
int GetOrientation(Vector2f p, Vector2f q, Vector2f r){
	// TODO
	return 0;
}


// TODO: Implement however you like
//       Ideally, take in a set of vertices, and return the set of vertices (or edges)
//       that are part of the hull.
//
// NOTE: I recommend some helper function to find the 'extremes' to start the algorithm.
// NOTE: I recommend some helper function to find the 'orientation' of the points.
//       We have cross product which we can use to help us determine orientation.
int[] ConvexHull_JarvisMarch(ref Vector2f[] vertices){
    // Store the order of the vertices to create the triangulation
    int[] resultIndices;
   
    return resultIndices;
}


// Helper function I wrote to draw thicker points
void DrawPointScaled(SDL_Renderer* renderer, int x, int y, size_t size=1){
    for(int s = x; s < x+size; ++s){
        for(int t = y; t < y+size; ++t){
            SDL_RenderDrawPoint(renderer,s,t);
        }
    }
}


void HandleEvents(SDL_Event e){
    if(e.type == SDL_QUIT){
        myApp.QuitApplication(); 
    }
}

void HandleKeyboard(){

}

void HandleGraphics(SDL_Renderer* renderer){
         // Draw the vertices
        SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);
        for(int i=0; i < vertices.length; i++){
            DrawPointScaled(renderer,cast(int)vertices[i].x,cast(int)vertices[i].y,6);
        }

        // Draw the set of our convex hull vertices
        // Do our drawing
        auto hull = ConvexHull_JarvisMarch(vertices);

        if(hull.length >0){
            // Draw the points in the convex hull
            SDL_SetRenderDrawColor(renderer,0,255,0,SDL_ALPHA_OPAQUE);
            for(int i=0; i < hull.length; i++){
                DrawPointScaled(renderer,cast(int)vertices[hull[i]].x,cast(int)vertices[hull[i]].y,5);
            }
            SDL_SetRenderDrawColor(renderer,0,0,255,SDL_ALPHA_OPAQUE);
            // Draw the line segment connecting the hull
            for(int i=0; i < hull.length - 1; i++){
                SDL_RenderDrawLine(renderer,cast(int)vertices[hull[i]].x,cast(int)vertices[hull[i]].y,
                                            cast(int)vertices[hull[i+1]].x,cast(int)vertices[hull[i+1]].y);
            }
        }
		// Draw last part of the hull
        if(hull.length > 1){
            SDL_RenderDrawLine(renderer,cast(int)vertices[hull[hull.length-1]].x,cast(int)vertices[hull[hull.length-1]].y,
									cast(int)vertices[hull[0]].x,cast(int)vertices[hull[0]].y);
        }
}


/// Entry point into a D applicaiton.
/// The 'name' of this functions is '_Dmain' if you are
/// otherwise searching for the entry in a debugger.
void main(string[] args)
{
    if(args.length < 2){
        writeln("Please provide 1 argument for the file you want to load");
        writeln("e.g. ./prog points.txt");
        return;
    }
    // Load our data
    vertices = LoadVerticesFromFile(args[1]);
    writeln(vertices);
    // Setup which functions to call to handle various events
    myApp.SetEventHandler(&HandleEvents); 
    myApp.SetKeyboardHandler(&HandleKeyboard); 
    myApp.SetGraphicsHandler(&HandleGraphics); 
    myApp.Loop();
}
