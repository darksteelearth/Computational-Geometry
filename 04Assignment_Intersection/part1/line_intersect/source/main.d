module main;

// D standard library imports
import std.stdio;
// Third party and dependency imports
import bindbc.sdl;
// Imports from our project
import app;

import util;

// One global application
App myApp;



/// Intersection equation
Point intersectLine(Point p0, Point p1, Point p2, Point p3)
{
    // Differences in x- and y-coordinates
    double deltaX1 = p1.x - p0.x;
    double deltaY1 = p1.y - p0.y;
    double deltaX2 = p3.x - p2.x;
    double deltaY2 = p3.y - p2.y;

    // If both lines are parallel and vertical
    if (deltaX1 == 0 && deltaX2 == 0)
    {
        return Point(double.nan, double.nan);
    }

    // If one line is vertical
    if (deltaX1 == 0 || deltaX2 == 0)
    {
        double m, b, x, y;

        if (deltaX1 == 0)
        {
            m = deltaY2 / deltaX2;
            b = p2.y - (m * p2.x);
            x = p0.x;
        }

        else if (deltaX2 == 0)
        {
            m = deltaY1 / deltaX1;
            b = p0.y - (m * p0.x);
            x = p2.x;
        }

        y = m * x + b;
        return Point(x, y);
    }

    // Calculate slopes
    double m1 = deltaY1 / deltaX1;
    double m2 = deltaY2 / deltaX2;

    // If lines are parallel
    if (m1 == m2)
    {
        return Point(double.nan, double.nan);
    }

    // Calculate y-intercepts
    double b1 = p0.y - (m1 * p0.x);
    double b2 = p2.y - (m2 * p2.x);

    double x = (b2 - b1) / (m1 - m2);
    double y = m1 * x + b1;
    Point result = Point(x, y);

    return result;
}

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
    // Retrieve and store the mouse position in SDL
    int mousex,mousey;
    SDL_GetMouseState(&mousex,&mousey);

    // Create two line segments
    Point a = Point(mousex,mousey);
    Point b = Point(200,100);
    Point c = Point(400,320);
    Point d = Point(200,350);

    // Create a line by subtracting each vector from the other
    Vector2f line1 = b - a;
    Vector2f line2 = d - c;

    SDL_SetRenderDrawColor(renderer,0,255,0,SDL_ALPHA_OPAQUE);
    SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);

    // Draw the line segment
    // Segment 1 (ab)
    SDL_RenderDrawLine(renderer,cast(int)a.x,cast(int)a.y,cast(int)b.x,cast(int)b.y);
    // Segment 2 (cd)
    SDL_RenderDrawLine(renderer,cast(int)c.x,cast(int)c.y,cast(int)d.x,cast(int)d.y);

    // Compute the intersection
    Point intersection = intersectLine(a,b,c,d);
    // Display the intersection
    SDL_Rect r;
    r.x = cast(int)intersection.x;
    r.y = cast(int)intersection.y;
    r.w = 10;
    r.h = 10;
    SDL_SetRenderDrawColor(renderer,255,0,0,SDL_ALPHA_OPAQUE);
    SDL_RenderDrawRect(renderer, &r);         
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
