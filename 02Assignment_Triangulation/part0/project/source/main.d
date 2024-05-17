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

/// Static module level constructor to create an app
shared static this(){
    myApp = App(640,480,"D Geometry App");
}

void HandleEvents(SDL_Event e){
    if(e.type == SDL_QUIT){
        myApp.QuitApplication(); 
    }
}

void HandleKeyboard(){

}

void HandleGraphics(SDL_Renderer* renderer){
    // Draw a simple line segment with our two vertices
    // Note: Here's a little trick to try to make it easier
    //       reuse a type, but give some information to the user
    //       about the intent. Use the 'using' keyword 
    //       (Can also use at global scope if needed everywhere)
    alias Point = Vector2f;

    // Create three points for our triangle
    // Below is the rough visualization of the
    // triangle
    /*
       b            a 
       ++++++++++++
       +         +
        +       +
         +     +
          +   +
           + +
            +
            c
     */
    Point a=Point(400,100);
    Point b=Point(200,100);
    Point c=Point(300,350);

    // Vector 'ab', 'bc', and 'ca'
    // Which describe the vector to get
    // from 'a to b' for example
    Vector2f ab = b - a;
    Vector2f bc = b - c;
    Vector2f ca = c - a;
    /*
       vector(ab) = -200,10
       b            a 
       <-----------
     */

    // For a sanity check, it's useful
    // to write some helper functions as well.
    ab.Print("ab");
    bc.Print("bc");
    ca.Print("ca");

    // Draw the line segment
    // Segment 1 (ab)
    SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);
    SDL_RenderDrawLine(renderer,cast(int)a.x,cast(int)a.y,cast(int)b.x,cast(int)b.y);
    // Segment 2 (bc)
    SDL_SetRenderDrawColor(renderer,164,164,164,SDL_ALPHA_OPAQUE);
    SDL_RenderDrawLine(renderer,cast(int)b.x,cast(int)b.y,cast(int)c.x,cast(int)c.y);
    // Segment 3 (ca)
    SDL_SetRenderDrawColor(renderer,96,96,96,SDL_ALPHA_OPAQUE);
    SDL_RenderDrawLine(renderer,cast(int)c.x,cast(int)c.y,cast(int)a.x,cast(int)a.y);

    // Check if mouse is outside of any of our '3' vertices
    // in this demo.
    // Retrieve and store the mouse position in SDL
    int mousex;
    int mousey;
    SDL_GetMouseState(&mousex,&mousey);
    Point themouse = Point(mousex,mousey);

    // If on left hand side, then positive
    // Change color that we draw based on 'isLeft' test
    if(isLeft(a,b,themouse) > 0.0f){
        SDL_SetRenderDrawColor(renderer,255,0,0,128);
    }else{
        SDL_SetRenderDrawColor(renderer,0,255,0,128); 
    } 
    // Draw some guideline from the midpoint of a segment to our mouse
    Vector2f ref1 = CreateMidpoint(a,b);
    SDL_RenderDrawLine(renderer,cast(int)themouse.x,cast(int)themouse.y, cast(int)ref1.x, cast(int)ref1.y);				

    // If on left hand side, then positive
    // Change color that we draw based on 'isLeft' test
    if(isLeft(b,c,themouse) > 0.0f){
        SDL_SetRenderDrawColor(renderer,255,0,0,128);
    }else{
        SDL_SetRenderDrawColor(renderer,0,255,0,128); 
    } 
    // Draw some guideline from the midpoint of a segment to our mouse
    Vector2f ref2 = CreateMidpoint(b,c);
    SDL_RenderDrawLine(renderer,cast(int)themouse.x,cast(int)themouse.y, cast(int)ref2.x, cast(int)ref2.y);				

    // If on left hand side, then positive
    // Change color that we draw based on 'isLeft' test
    if(isLeft(c,a,themouse) > 0.0f){
        SDL_SetRenderDrawColor(renderer,255,0,0,128);
    }else{
        SDL_SetRenderDrawColor(renderer,0,255,0,128); 
    } 
    // Draw some guideline from the midpoint of a segment to our mouse
    Vector2f ref3 = CreateMidpoint(c,a);
    SDL_RenderDrawLine(renderer,cast(int)themouse.x,cast(int)themouse.y, cast(int)ref3.x, cast(int)ref3.y);				

    // The only purpose of this little snippet, 
    // is to build a tiny visualization of which
    // way the vertices are oriented (counter-clockwise)
    static float grow =0;
    if(grow < b.x){
        grow++;
    }
    if(grow>=b.x){
        grow-=b.x;
    }
    SDL_RenderDrawLine(renderer, cast(int)a.x, cast(int)a.y, cast(int)a.x- cast(int)grow, cast(int)b.y);
}


/// Entry point into a D applicaiton.
/// The 'name' of this functions is '_Dmain' if you are
/// otherwise searching for the entry in a debugger.
void main(string[] args)
{

    // Setup which functions to call to handle various events
    myApp.SetEventHandler(&HandleEvents); 
    myApp.SetKeyboardHandler(&HandleKeyboard); 
    myApp.SetGraphicsHandler(&HandleGraphics); 
    myApp.Loop();
}
