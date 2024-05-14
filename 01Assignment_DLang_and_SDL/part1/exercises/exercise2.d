// Modify one of the examples from https://tour.dlang.org/
// Place it in this file.
// We will run these with rdmd

import std.stdio : writeln;
import std.algorithm;

void main()
{
    writeln("Initializing dynamic arrays:");
    int[] test = [3, 9, 11, 7, 2, 76, 90, 6];
    int[] test2 = [1, 2, 3, 4, 5, 6, 7, 8];

    test.writeln;
    test2.writeln;

    writeln("Creating slices of each array:");
    auto subView1 = test[3 .. $];
    auto subView2 = test2[3 .. $];

    subView1.writeln;
    subView2.writeln;

    writeln("Concatenating the slices, sorting the result, and filtering out odd numbers:");
    auto newArr = (subView1 ~ subView2).sort.filter!(n => n % 2 == 0);

    newArr.writeln;
}
