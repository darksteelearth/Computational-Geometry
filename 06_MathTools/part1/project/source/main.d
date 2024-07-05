module main;

// D standard library imports
import std.stdio;
import std.math;
// Third party and dependency imports
import bindbc.sdl;
// Imports from our project
import app;

import util;

// One global application
App myApp;

// Two different triangles
Triangle2[] gTriangles;

/// Helper method to calculate the midpoint of the line formed by v1 and v2
Point2 Midpoint(Vertex2 v1, Vertex2 v2) {
    Point2 midpoint;

    midpoint.x = (v1.x + v2.x) / 2;
    midpoint.y = (v1.y + v2.y) / 2;

    return midpoint;
}

/// Helper method to calculate the slope of the line formed by v1 and v2
float Slope(Vertex2 v1, Vertex2 v2) {
    if (v1.x == v2.x) { // If slope is infinite, return a sufficiently large value
        return 100000f;
    }
    return (v2.y - v1.y) / (v2.x - v1.x);
}

/// Returns a perpendicular bisector given two points
LineSegment PerpendicularBisector(Vertex2 v1, Vertex2 v2){
    LineSegment result;
    
    Point2 midpoint = Midpoint(v1, v2);
    float lineSlope = Slope(v1, v2);
    float bisectorSlope;

    if (lineSlope == 0) // If bisector slope is infinite
    {
        bisectorSlope = -100000f;
    }
    else
    {
        bisectorSlope = -1.0f / lineSlope;
    }

    float scale = 200.0f;
    result.v1.x = midpoint.x + scale;
    result.v1.y = midpoint.y + bisectorSlope * scale;

    result.v2.x = midpoint.x - scale;
    result.v2.y = midpoint.y - bisectorSlope * scale;
    
    return result;
}

// One strategy for solving with a numeric equation.
//  Generate a circle through 3 points:
//  https://www.youtube.com/watch?v=HleAPDfmk2E
Circle ComputeCircumCircle(Triangle2 t, LineSegment bisector1,
						 LineSegment bisector2){
	Circle result;
        
    result.center = GetSegmentIntersection(bisector1, bisector2);

    Vertex2 tVertex = t.v1;

    // Distance between the circumcenter and a vertex
    result.radius = sqrt(pow(tVertex.x - result.center.x, 2) + pow(tVertex.y - result.center.y, 2));

	return result;
}

/// Draw an approximate Circle
void DrawLineSegment(SDL_Renderer* renderer, LineSegment l){
    SDL_RenderDrawLine(renderer,cast(int)l.v1.x,cast(int)l.v1.y,cast(int)l.v2.x,cast(int)l.v2.y);
}

/// Draw a circle approxmiately
/// r is the radius
void DrawCircle(SDL_Renderer* renderer, Vertex2 c, float r){
    SDL_SetRenderDrawColor(renderer,255,255,0,SDL_ALPHA_OPAQUE);
	for(real samples = 0; samples < 360; ++samples){
		float xp = r * cos(samples);
		float yp = r * sin(samples);
		SDL_RenderDrawPoint(renderer,cast(int)(xp+c.x),cast(int)(yp+c.y));
	}
}

/// Static module level constructor to create an app
shared static this(){
    myApp = App(640,480,"D Geometry App");

    Vertex2 v1 = Vertex2(130.0f,30.0f);
    Vertex2 v2 = Vertex2(360.0f,140.0f);
    Vertex2 v3 = Vertex2(180.0f,280.0f);
    
    Triangle2 tri = Triangle2(v1,v2,v3);
	gTriangles ~= tri;

}

/// Draw a triangle
void DrawTriangle2(SDL_Renderer* renderer, Triangle2 t){
	// Draw each edge
    SDL_SetRenderDrawColor(renderer,255,0,0,SDL_ALPHA_OPAQUE);
    SDL_RenderDrawLine(renderer,cast(int)t.v1.x,cast(int)t.v1.y,cast(int)t.v2.x,cast(int)t.v2.y);
    SDL_RenderDrawLine(renderer,cast(int)t.v2.x,cast(int)t.v2.y,cast(int)t.v3.x,cast(int)t.v3.y);
    SDL_RenderDrawLine(renderer,cast(int)t.v3.x,cast(int)t.v3.y,cast(int)t.v1.x,cast(int)t.v1.y);

    // Render each point
    SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);
        DrawScaledPoint(renderer, cast(int)t.v1.x,cast(int)t.v1.y,6);
        DrawScaledPoint(renderer, cast(int)t.v2.x,cast(int)t.v2.y,6);
        DrawScaledPoint(renderer, cast(int)t.v3.x,cast(int)t.v3.y,6);
}

void HandleEvents(SDL_Event e){
    if(e.type == SDL_QUIT){
        myApp.QuitApplication(); 
    }
}

void HandleKeyboard(){

}

/// Draw a point at a larger size
/// Note: The origin of the point is the top-left corner
///       for this algorithm, and not centered on x and y.
void DrawScaledPoint(SDL_Renderer* r, int x, int y, int size=4){
    for(int i=0; i < size; ++i){
        for(int j=0; j < size; ++j){
            SDL_RenderDrawPoint(r,x+i,y+j);
        }
    }
}

void HandleGraphics(SDL_Renderer* renderer){
    // Retrieve and store the mouse position in SDL
    int mousex,mousey;
    SDL_GetMouseState(&mousex,&mousey);

    foreach(tri ; gTriangles){
		// Draw the triangle
        DrawTriangle2(renderer,tri);
		// Compute the Perpendicular bisector
		auto pb1 = PerpendicularBisector(tri.v1, tri.v2);
		auto pb2 = PerpendicularBisector(tri.v2, tri.v3);
		auto pb3 = PerpendicularBisector(tri.v3, tri.v1);
		// Draw segments for all of the perpendicular
		// bisectors
		DrawLineSegment(renderer,pb1);
		DrawLineSegment(renderer,pb2);
		DrawLineSegment(renderer,pb3);
		// Draw the circumcircle for the triangle
		auto circle = ComputeCircumCircle(tri,pb1,pb2);
		DrawCircle(renderer,circle.center,circle.radius);
    }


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
