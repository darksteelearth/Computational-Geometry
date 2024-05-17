// On linux compile with:
// g++ -std=c++17 main.cpp -o prog -lSDL2 -ldl
// On windows compile with (if using mingw)
// g++ main.cpp -o prog.exe -lmingw32 -lSDL2main -lSDL2
// On Mac compile with:
// clang++ main.cpp -I/Library/Frameworks/SDL2.framework/Headers -F/Library/Frameworks -framework SDL2

// C++ Standard Libraries
#include <iostream>
// Third Party
#if defined(LINUX) || defined(MINGW)
    #include <SDL2/SDL.h>
#else // This works for Mac
    #include <SDL.h>
#endif

#include <fstream>
#include <vector>
#include <string>

#include "Math.hpp"

void PrintVector(std::string text, Vector2f v){
	std::cout << text << ": (" << v.x << "," << v.y << ")" << std::endl;
}

int main(int argc, char* argv[]){
    // Create a window data type
    // This pointer will point to the 
    // window that is allocated from SDL_CreateWindow
    SDL_Window* window=nullptr;

    // Initialize the video subsystem.
    // iF it returns less than 1, then an
    // error code will be received.
    if(SDL_Init(SDL_INIT_VIDEO) < 0){
        std::cout << "SDL could not be initialized: " <<
                  SDL_GetError();
    }else{
        std::cout << "SDL video system is ready to go\n";
    }
    // Request a window to be created for our platform
    // The parameters are for the title, x and y position,
    // and the width and height of the window.
    window = SDL_CreateWindow("isLeft counterclockwise (PointInTriangle) Demo",20, 20, 640,480,SDL_WINDOW_SHOWN);

    SDL_Renderer* renderer = nullptr;
    renderer = SDL_CreateRenderer(window,-1,SDL_RENDERER_ACCELERATED);
    
    // Draw a simple line segment with our two vertices
    // Note: Here's a little trick to try to make it easier
    //       reuse a type, but give some information to the user
    //       about the intent. Use the 'using' keyword 
    //       (Can also use at global scope if needed everywhere)
    using Point = Vector2f;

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
    Point a(400,100);
    Point b(200,100);
    Point c(300,350);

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
	PrintVector("ab",ab);
	PrintVector("bc",bc);
	PrintVector("ca",ca);
 
    // Infinite loop for our application
    bool gameIsRunning = true;

    // Main application loop
    while(gameIsRunning){
        SDL_Event event;

        // (1) Handle Input
        // Start our event loop
        while(SDL_PollEvent(&event)){
            // Handle each specific event
            if(event.type == SDL_QUIT){
                gameIsRunning= false;
            }
        }
        // (2) Handle Updates
        
        // (3) Clear and Draw the Screen
        // Gives us a clear "canvas"
        SDL_SetRenderDrawColor(renderer,0,0,0,SDL_ALPHA_OPAQUE);
        SDL_RenderClear(renderer);

        // Draw the line segment
        // Segment 1 (ab)
        SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);
        SDL_RenderDrawLine(renderer,a.x,a.y,b.x,b.y);
        // Segment 2 (bc)
        SDL_SetRenderDrawColor(renderer,164,164,164,SDL_ALPHA_OPAQUE);
        SDL_RenderDrawLine(renderer,b.x,b.y,c.x,c.y);
        // Segment 3 (ca)
        SDL_SetRenderDrawColor(renderer,96,96,96,SDL_ALPHA_OPAQUE);
        SDL_RenderDrawLine(renderer,c.x,c.y,a.x,a.y);

        // Check if mouse is outside of any of our '3' vertices
        // in this demo.
		// Retrieve and store the mouse position in SDL
        int mousex,mousey;
        SDL_GetMouseState(&mousex,&mousey);
        Point themouse(mousex,mousey);

        // If on left hand side, then positive
        // Change color that we draw based on 'isLeft' test
        if(isLeft(a,b,themouse) > 0.0f){
            SDL_SetRenderDrawColor(renderer,255,0,0,128);
        }else{
            SDL_SetRenderDrawColor(renderer,0,255,0,128); 
        } 
        // Draw some guideline from the midpoint of a segment to our mouse
		Vector2f ref1 = CreateMidpoint(a,b);
        SDL_RenderDrawLine(renderer,themouse.x,themouse.y, ref1.x, ref1.y);				
        
        // If on left hand side, then positive
        // Change color that we draw based on 'isLeft' test
        if(isLeft(b,c,themouse) > 0.0f){
            SDL_SetRenderDrawColor(renderer,255,0,0,128);
        }else{
            SDL_SetRenderDrawColor(renderer,0,255,0,128); 
        } 
        // Draw some guideline from the midpoint of a segment to our mouse
		Vector2f ref2 = CreateMidpoint(b,c);
        SDL_RenderDrawLine(renderer,themouse.x,themouse.y, ref2.x, ref2.y);				

        // If on left hand side, then positive
        // Change color that we draw based on 'isLeft' test
        if(isLeft(c,a,themouse) > 0.0f){
            SDL_SetRenderDrawColor(renderer,255,0,0,128);
        }else{
            SDL_SetRenderDrawColor(renderer,0,255,0,128); 
        } 
        // Draw some guideline from the midpoint of a segment to our mouse
		Vector2f ref3 = CreateMidpoint(c,a);
        SDL_RenderDrawLine(renderer,themouse.x,themouse.y, ref3.x, ref3.y);				

		// The only purpose of this little snippet, 
		// is to build a tiny visualization of which
		// way the vertices are oriented (counter-clockwise)
        static int grow =0;
        if(grow < b.x){
            grow++;
        }
        if(grow>=b.x){
            grow-=b.x;
        }
        SDL_RenderDrawLine(renderer, a.x, a.y, a.x-grow, b.y);


        // Small hack to slow down SDL
        SDL_Delay(50);
        // Finally show what we've drawn
        SDL_RenderPresent(renderer);
    }

    // We destroy our window. We are passing in the pointer
    // that points to the memory allocated by the 
    // 'SDL_CreateWindow' function. Remember, this is
    // a 'C-style' API, we don't have destructors.
    SDL_DestroyWindow(window);
    
    // our program.
    SDL_Quit();
    return 0;
}
