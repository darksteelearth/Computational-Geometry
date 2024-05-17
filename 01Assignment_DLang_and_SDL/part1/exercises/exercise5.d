// Modify one of the examples from https://tour.dlang.org/
// Place it in this file.
// We will run these with rdmd

import std.stdio : writeln;
import std.array;
import std.algorithm;

/**
Template class that allows
generic implementation of musical keys.
Params:
    name: the name of the key
    scale: an array of notes (as strings) in the key scale
*/
class Key(string name, string[] scale)
{
    void printName()
    {
        writeln("Key: ", name);
    }

    void printScale()
    {
        writeln("Scale: ", scale.join(", "));
    }

    void printNumSharps()
    {
        auto sharps = scale.filter!(note => note.canFind("#"));
        writeln("Number of sharps: ", sharps.array.length);
    }

    void printNumFlats()
    {
        auto flats = scale.filter!(note => note.canFind("b"));
        writeln("Number of flats: ", flats.array.length);
    }
}

class CMajor : Key!("C major", ["C", "D", "E", "F", "G", "A", "B"]) {
}

class GMajor : Key!("G major", ["G", "A", "B", "C", "D", "E", "F#"]) {
}

class DMinor : Key!("D minor", ["D", "E", "F", "G", "A", "Bb", "C#"]) {
}

/**
Template function which takes any
type T that implements functions printName, printScale, 
printNumSharps, and printNumFlats.
Params:
    key: a Key object
*/
void printKey(T)(T key)
{
    key.printName();
    key.printScale();
    key.printNumSharps();
    key.printNumFlats();
    writeln(""); // to separate key information for readability
}

void main()
{
    auto key1 = new CMajor;
    auto key2 = new GMajor;
    auto key3 = new DMinor;

    printKey(key1);
    printKey(key2);
    printKey(key3);
}
