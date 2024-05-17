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


/// Helper function that will 'wrap-around' a data structure given a 
/// provided index.
size_t GetIndex(Vector2f[] v, size_t index){
    // Retrieve the size of our vector
    size_t len = v.length;
    // Most of the time, we'd hope to be within the bounds
    // of our data structure, so a simple test.
    if(index < len && index > 0){
        return index;
    }

    // If our index is greater than the size, we need to wrap around
    // Most often this happens when accessing the (last_element + 1)
    if(index >= len){
        return index % len;
    }

    // If the index is smaller than 0, then we need to wrap to the
    // last entry.
    // Note: A negative value % len returns a negative value.
    //       We then add the length of our collection, to wrap us
    //       back up to a positive value within the collection.
    if(index < 0){
        return index % len + len; 
    }

    // Default case
    return index;
}

// TODO: Implement however you like
size_t[] Triangulate(Vector2f[] vertices){
   
    // Store the order of the vertices to create the triangulation
    size_t[] resultIndices;

    return resultIndices;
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





void HandleEvents(SDL_Event e){
    if(e.type == SDL_QUIT){
        myApp.QuitApplication(); 
    }
}

void HandleKeyboard(){

}

void HandleGraphics(SDL_Renderer* renderer){
        // Make sure to draw our vertices a specific color
        SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);
        // Draw the first four vertices
        for(size_t i=0; i < vertices.length-1; i++){
            SDL_RenderDrawLine(renderer,
                                cast(int)vertices[i].x,
                                cast(int)vertices[i].y,
                                cast(int)vertices[i+1].x,
                                cast(int)vertices[i+1].y);
        }
        // Draw the special case for the last one
        size_t len = vertices.length-1;
            SDL_RenderDrawLine(renderer,
                                cast(int)vertices[len].x,
                                cast(int)vertices[len].y,
                                cast(int)vertices[0].x,
                                cast(int)vertices[0].y);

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
