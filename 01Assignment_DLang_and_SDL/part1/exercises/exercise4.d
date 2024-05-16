// Modify one of the examples from https://tour.dlang.org/
// Place it in this file.
// We will run these with rdmd

import std.stdio : writeln;
import std.math;

class EquilateralShape
{
    protected string name;
    protected int numSides;
    protected double sideLength;

    // Constructor
    this(string name, int numSides, double sideLength)
    {
        this.name = name;
        this.numSides = numSides;
        this.sideLength = sideLength;
    }

    final string getName()
    {
        return name;
    }

    final int getNumSides()
    {
        return numSides;
    }

    final double getSideLength()
    {
        return sideLength;
    }

    double calculatePerimeter()
    {
        return sideLength * numSides;
    }

    abstract double calculateArea();
}

class Square : EquilateralShape
{
    // Constructor
    this(double sideLength)
    {
        // Call base class constructor
        super("square", 4, sideLength);
    }

    override double calculateArea()
    {
        return sideLength * sideLength;
    }
}

class EquilateralTriangle : EquilateralShape
{
    this(double sideLength)
    {
        super("equilateral triangle", 3, sideLength);
    }

    override double calculateArea()
    {
        return (sqrt(3.0) / 4) * sideLength * sideLength;
    }
}

void main()
{
    EquilateralShape[] shapes = [
        new Square(10),
        new EquilateralTriangle(15.3)
    ];

    foreach (shape; shapes)
    {
        writeln("Shape name: ", shape.getName());
        writeln("Number of sides: ", shape.getNumSides());
        writeln("Side length: ", shape.getSideLength());
        writeln("Area: ", shape.calculateArea());
        writeln("Perimeter: ", shape.calculatePerimeter(), "\n");
    }
}
