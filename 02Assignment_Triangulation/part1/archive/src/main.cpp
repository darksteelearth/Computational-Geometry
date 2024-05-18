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
#include <numeric> // for iota
#include <algorithm>

#include "Math.hpp"

/// Helper function that will 'wrap-around' a data structure given a 
/// provided index.
int GetIndex(const std::vector<Vector2f> v, int index){
    // Retrieve the size of our vector
    int len = v.size();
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
std::vector<int> Triangulate(std::vector<Vector2f> vertices){
   
    // Store the order of the vertices to create the triangulation
    std::vector<int> resultIndices;

    return resultIndices;
}


// Helper funtion for loading vertices from a file
std::vector<Vector2f> LoadVerticesFromFile(std::string filename){
    std::vector<Vector2f> vertices;
    std::fstream fs;
    bool firstRead=true;

    fs.open(filename,std::fstream::in);
    while(!fs.eof()){
        int x,y,segs;
        if(firstRead){
            fs >> segs;
            firstRead = false;
        }else{
            fs >> x >> y;
            if(segs>0){
                vertices.emplace_back(x,y);
                segs--;
            }
            std::cout << "Read in: " << x << "," << y << std:: endl;;
        }
    }

    fs.close();
    return vertices;
}

int main(int argc, char* argv[]){

    if(argc < 2){
        std::cout << "Please provide 1 argument for the file you want to load" << std::endl;
        std::cout << "e.g. ./prog points.txt" << std::endl;
        return 0;
    }

    // Load our data
    std::vector<Vector2f> vertices = LoadVerticesFromFile(argv[1]);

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
    window = SDL_CreateWindow("C++ SDL2 Window",20, 20, 640,480,SDL_WINDOW_SHOWN);

    SDL_Renderer* renderer = nullptr;
    renderer = SDL_CreateRenderer(window,-1,SDL_RENDERER_ACCELERATED);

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

        // Do our drawing
        SDL_SetRenderDrawColor(renderer,255,255,255,SDL_ALPHA_OPAQUE);

        // Draw the first four vertices
        for(int i=0; i < vertices.size()-1; i++){
            SDL_RenderDrawLine(renderer,
                                vertices[i].x,
                                vertices[i].y,
                                vertices[i+1].x,
                                vertices[i+1].y);
        }
        // Draw the special case for the last one
        int len = vertices.size()-1;
            SDL_RenderDrawLine(renderer,
                                vertices[len].x,
                                vertices[len].y,
                                vertices[0].x,
                                vertices[0].y);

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
