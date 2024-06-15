module main;

// D standard library imports
import std.stdio;
// Third party and dependency imports
import bindbc.sdl;
// Imports from our project
import app;
import pathfinding;

import util;

// One global application
App myApp;
// Create our initial 'grid' of nodes
Grid grid;



/// Static module level constructor to create an app
shared static this(){
    myApp = App(640,480,"D Geometry App");
    grid = Grid(40,30);
}

void HandleEvents(SDL_Event e){
    if(e.type == SDL_QUIT){
        myApp.QuitApplication(); 
    }
}

void HandleKeyboard(){

}

void HandleGraphics(SDL_Renderer* renderer){
    // Draw the grid
    grid.DrawAGrid(renderer);

    // Set the goal point in the grid
    int mouseX,mouseY;
    Uint32 mouseState = SDL_GetMouseState(&mouseX,&mouseY);
    if(mouseState == SDL_BUTTON_LEFT){
        grid.SetGoal(mouseX,mouseY);
    }

    // Highlight neighbors
    grid.DrawNeighbors(renderer,mouseX,mouseY);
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
