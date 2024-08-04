module main;

// D standard library imports
import std.stdio;
import std.math;
import std.container;
import std.random;
import std.range;
import std.datetime.stopwatch;

import bindbc.sdl;

// Imports from the project
import app;
import util;
import voronoi;

App myApp;

Point[] sites;
LineSegment[] voronoiEdges;

int time = 0; // the current elapsed time (resets periodically)
int tempTotalTime = 0; // temporary variable for the total time elapsed
float scaleFactor = 1.0f; // the current scale factor
float scaleTotal = 1.0f; // the cumulative scale factor
float growthFactor = 1.02f; // the speed of the zoom
int generationInterval = 30; // time between diagram generations
int leftBound, topBound; // bounding coordinates for the diagram

// Helper function for drawing line segments
void DrawLineSegment(SDL_Renderer* renderer, LineSegment l){
    SDL_RenderDrawLine(renderer, cast(int) l.v1.x, cast(int) l.v1.y, cast(int) l.v2.x, cast(int) l.v2.y);
}

/// Static module level constructor to create an app
shared static this(){
    myApp = App(windowX, windowY, "Voronoi Diagram");
}

void HandleEvents(SDL_Event e){
    if(e.type == SDL_QUIT){
        myApp.QuitApplication(); 
    }
}

void HandleKeyboard(){

}

void HandleGraphics(SDL_Renderer* renderer){
    time++;
    scaleFactor = pow(growthFactor, time);

    if (leftBound > -300 || topBound > -300) {
        leftBound = cast(int) (0.5 * windowX * (1 - (scaleTotal / 100)));
        topBound = cast(int) (0.5 * windowY * (1 - (scaleTotal / 100)));
        scaleTotal = pow(growthFactor, tempTotalTime);
        tempTotalTime++;
    }

    if (time % generationInterval == 1) {
        float distToCenterX = ((windowX * (scaleFactor - 1)) / 2); // x-distance to the center of the scaled viewport
        float distToCenterY = ((windowY * (scaleFactor - 1)) / 2); // y-distance to the center of the scaled viewport

        // Apply the scale factor to all sites, and center them within the window 
        for (int i = 0; i < sites.length; i++) 
        {
            sites[i] = sites[i].scale(scaleFactor, 0, 0).translate(-distToCenterX, -distToCenterY);
        }

        auto pointSet = redBlackTree!((a, b) => comparePoints(a, b), false, Point)(sites);

        // Generate new sites at the center of the window
        for (int i = 0; i < 30; i++) 
        {
            int x = cast(int) (uniform(0, windowX));
            int y = cast(int) (uniform(0, windowY));

            pointSet.insert(new Point(x, y));
        }

        sites = pointSet[].array();

        voronoiEdges = [];

        auto edges = voronoiDiagram(sites);

        // Add new edges
        for (int i = 0; i < edges.length; i++)
        {
            auto edge = edges[i];
            LineSegment line = LineSegment(new Point(edge.start.x, edge.start.y), new Point(edge.end.x, edge.end.y));
            voronoiEdges ~= line;
        }

        // Reset time and scale factor
        time = 1;
        scaleFactor = 1.0f;
    }

    SDL_SetRenderDrawColor(renderer, 255, 255, 255, SDL_ALPHA_OPAQUE);

    // Scale sites
    for (int i = 0; i < sites.length; i++)
    {
        auto site = sites[i];
        auto scaledSite = site.scale(scaleFactor / 100, windowX / 2, windowY / 2);

        // Increase bounding box margins by 100 to ensure points inside bounding box are not removed
        if (!pointOutsideBox(scaledSite, leftBound - 100, topBound - 100, windowX - leftBound + 100, windowY - topBound + 100))
        {
            SDL_RenderDrawPoint(renderer, cast(int) scaledSite.x, cast(int) scaledSite.y);
        }
        else
        {
            sites = sites[0 .. i] ~ sites[i + 1 .. $]; // Remove site (out of bounds)
        }
    }

    // Scale edges
    for (int j = 0; j < voronoiEdges.length; j++)
    {
        auto edge = voronoiEdges[j];
        LineSegment scaledEdge = LineSegment(edge.v1.scale(scaleFactor / 100, windowX / 2, windowY / 2), edge.v2.scale(scaleFactor / 100, windowX / 2, windowY / 2));
        bool clipped = clipLine(scaledEdge, leftBound, topBound, windowX - leftBound, windowY - topBound);

        if (clipped)
        {
            DrawLineSegment(renderer, scaledEdge);
        }
        else
        {
            voronoiEdges = voronoiEdges[0 .. j] ~ voronoiEdges[j + 1 .. $]; // Remove edge (out of bounds)
        }
    }
}

void testVoronoi() {
    auto pointSet = redBlackTree!((a, b) => comparePoints(a, b), false, Point);

    for (int i = 0; i < 10000; i++)
    {
        auto x = cast(int)(uniform(0, windowX));
        auto y = cast(int)(uniform(0, windowY));

        pointSet.insert(new Point(x, y));
    }

    auto testSites = pointSet[].array();
    writeln("number of sites: ", testSites.length);

    auto sw = StopWatch(AutoStart.no);
    sw.start();
    auto v = voronoiDiagram(testSites);
    sw.stop();

    long msecs = sw.peek.total!"msecs";
    writeln("ms: ", msecs);
}

void main(string[] args)
{
    leftBound = windowX / 2;
    topBound = windowY / 2;

    myApp.SetEventHandler(&HandleEvents); 
    myApp.SetKeyboardHandler(&HandleKeyboard); 
    myApp.SetGraphicsHandler(&HandleGraphics); 
    myApp.Loop();
}
