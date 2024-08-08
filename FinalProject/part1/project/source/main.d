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

VoronoiDiagram currentIteration;
VoronoiDiagram nextIteration;

enum Speed {FAST, NORMAL, SLOW};

int time = 0; // the current elapsed time (resets periodically)
float scaleFactor = 1.0f; // the current scale factor
float growthFactor; // the scaling rate
float scaleTotal; // the cumulative scale factor
int generationInterval = 100; // time between diagram generations
Speed animationSpeed = Speed.NORMAL; // the speed of the zoom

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

// Helper function to scale and draw edges
void scaleEdges(SDL_Renderer* renderer, LineSegment[] edges, float scaleFactor) {
    for (int j = 0; j < edges.length; j++)
    {
        auto edge = edges[j];
        auto scaledEdge = LineSegment(edge.v1.scale(scaleFactor / 100, windowX / 2, windowY / 2), edge.v2.scale(scaleFactor / 100, windowX / 2, windowY / 2));
        DrawLineSegment(renderer, scaledEdge);
    }
}

// Helper function to scale and draw sites
void scaleSites(SDL_Renderer* renderer, Point[] sites, float scaleFactor) {
    for (int i = 0; i < sites.length; i++)
    {
        auto site = sites[i];
        auto scaledSite = site.scale(scaleFactor / 100, windowX / 2, windowY / 2);
        SDL_RenderDrawPoint(renderer, cast(int) scaledSite.x, cast(int) scaledSite.y);
    }
}

// Returns the next Voronoi diagram following the current iteration
auto getNextIteration(float scaleFactor, float scaleTotal) {
    LineSegment[] newEdges;
    Point[] sites;
    auto newSites = redBlackTree!((a, b) => comparePoints(a, b), false, Point);

    double rightBound = ((windowX / 2) + windowX) * scaleTotal;
    double bottomBound = ((windowY / 2) + windowY) * scaleTotal;

    if (currentIteration)
    {
        float distToCenterX = ((windowX * (scaleFactor - 1)) / 2); // x-distance to the center of the scaled viewport
        float distToCenterY = ((windowY * (scaleFactor - 1)) / 2); // y-distance to the center of the scaled viewport

        // Apply the scale factor to all sites, and center them within the window 
        for (int i = 0; i < currentIteration.sites.length; i++)
        {
            auto transformedSite = currentIteration.sites[i].scale(scaleFactor, 0, 0).translate(-distToCenterX, -distToCenterY);
            if (!pointOutsideBox(transformedSite, -rightBound, -bottomBound, rightBound, bottomBound))
            {
                newSites.insert(transformedSite);
            }
        }
    }

    // Generate new sites at the center of the window
    for (int i = 0; i < 30; i++)
    {
        int x = cast(int)(uniform(0, windowX));
        int y = cast(int)(uniform(0, windowY));

        newSites.insert(new Point(x, y));
    }

    sites = newSites[].array;

    auto edges = voronoiDiagram(sites);

    // Add new edges
    for (int i = 0; i < edges.length; i++)
    {
        auto edge = edges[i];
        LineSegment line = LineSegment(new Point(edge.start.x, edge.start.y), new Point(edge.end.x, edge.end.y));
        bool clipped = clipLine(line, -rightBound, -bottomBound, rightBound, bottomBound);

        if (clipped)
        {
            newEdges ~= line;
        }
    }

    return new VoronoiDiagram(newEdges, sites);
}

void HandleGraphics(SDL_Renderer* renderer){
    time++;
    scaleFactor = pow(growthFactor, time);

    if (time % generationInterval == 1) {
        if (currentIteration is null)  // Starting diagram has not been initialized
        {
            int i = 1; // The current iteration
            auto nextScaleFactor = pow(growthFactor, generationInterval + 1);
            auto firstIteration = getNextIteration(growthFactor, growthFactor);

            // Iterate a couple of times to fill the window
            while (true) {
                currentIteration = i == 1 ? firstIteration : nextIteration;
                scaleTotal = pow(growthFactor, (generationInterval * i) + 1);
                nextIteration = getNextIteration(nextScaleFactor, scaleTotal);

                if (scaleTotal > 400) { // Limit the number of initial iterations
                    break;
                }

                i++;
            }
        } 
        else 
        {
            currentIteration = nextIteration;
            nextIteration = getNextIteration(scaleFactor, scaleTotal);
        }

        // Reset time and scale factor
        time = 1;
        scaleFactor = 1.0f;
    }

    SDL_SetRenderDrawColor(renderer, 255, 255, 255, SDL_ALPHA_OPAQUE);

    scaleSites(renderer, currentIteration.sites, scaleFactor);
    scaleEdges(renderer, currentIteration.edges, scaleFactor);
}

// Function for measuring the performance of voronoiDiagram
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
    switch(animationSpeed) {
        case Speed.FAST: {
            growthFactor = 1.02f;
            break;
        }
        case Speed.NORMAL: {
            growthFactor = 1.01f;
            break;
        }
        case Speed.SLOW: {
            growthFactor = 1.005f;
            break;
        }
        default: growthFactor = 1.01f;
    }

    myApp.SetEventHandler(&HandleEvents); 
    myApp.SetKeyboardHandler(&HandleKeyboard); 
    myApp.SetGraphicsHandler(&HandleGraphics); 
    myApp.Loop();
}
