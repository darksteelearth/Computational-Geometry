module rectangle;
// Annotations made by Mike Shah

// Libraries
import std.stdio;

// A rectangle struct
struct Rectangle {    

	// Poorly named variables that do not reflect their scope. 
	// m_ or 'm' reflects the variables scope to a class.
	// Note: Sometimes if our variable is private, we also prefer
	// 	 an 'underscore' in front of it (e.g. _width).
    uint width, height; 
	
    void SetWidth(uint w){
		width = w;
	}
	
	void SetHeight(uint h){
		height = h;
	}
    
    auto area() { 	
    	return width*height;
    }
}

// 'main()' is the entry point to our program
void main () {
  Rectangle rect;
 
  // Call a member function.
  rect.SetWidth(3);
  rect.SetHeight(4);
  
  // Print out the area function.
  writeln("area: ",rect.area());
	
}
