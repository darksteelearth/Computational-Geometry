module util;

// Phobos library dependencies
import std.stdio;
import std.math;
import std.container;
import std.typecons;
import std.algorithm;

// Struct for a line segment
struct LineSegment {
    Point v1;
    Point v2;
    this(ref LineSegment l) {
		v1 = l.v1;
		v2 = l.v2;
	}
}

// An event type for Fortune's algorithm
enum EventType {SITE, CIRCLE}

// Class representing an event
class Event {
    double y; // Sweepline y-coordinate
    EventType type; // The type of event
    int index; // Pseudo-index
    Arc arc; // Event arc

    this(double y, EventType type, int index, Arc arc) {
        this.y = y;
        this.type = type;
        this.index = index;
        this.arc = arc;
    }

    int opCmp(ref const Event e) const { 
        if (y > e.y) {
            return 1;
        } else if (y < e.y) {
            return -1;
        } else {
            if (index > e.index) {
                return 1;
            } else if (index < e.index) {
                return -1;
            } else {
                return 0;
            }
        }
    }
}

// Class representing a point in 2D space
class Point
{
    float x;
    float y;

    this(float x, float y)
    {
        this.x = x;
        this.y = y;
    }

    Point scale(float scaleFactor, float centerX, float centerY) {
        auto scaledX = (x - centerX) * scaleFactor + centerX;
        auto scaledY = (y - centerY) * scaleFactor + centerY;
        return new Point(cast(int) scaledX, cast(int) scaledY); // casting to int to avoid floating-point errors
    }

    Point translate(float dx, float dy) {
        return new Point(cast(int) (x + dx), cast(int) (y + dy)); // casting to int to avoid floating-point errors
    }

    int opCmp(Point otherPoint) const { 
        if (y > otherPoint.y) {
            return 1;
        } else if (y < otherPoint.y) {
            return -1;
        } else {
            if (x > otherPoint.x) {
                return 1;
            } else if (x < otherPoint.x) {
                return -1;
            } else {
                return 0;
            }
        }
    }
}

// Class representing an edge
class Edge {
    Point start;
    Point end;
    bool fromVertex; // bool indicating whether either endpoint is a voronoi vertex
    Point direction; // the direction vector

    this(Point start, Point end, bool fromVertex) {
        this.start = start;
        this.end = end;
        this.fromVertex = fromVertex;
    }
}

// Class for a pair of points
class PointPair {
    Point point1;
    Point point2;

    this(Point point1, Point point2) {
        this.point1 = point1;
        this.point2 = point2;
    }

    override bool opEquals(Object o)
    {
        PointPair otherPointPair = cast(PointPair) o;
        if ((point1 == otherPointPair.point1 && point2 == otherPointPair.point2) ||
            (point1 == otherPointPair.point2 && point2 == otherPointPair.point1))
        {
            return true;
        }
        return false;
    }

    override size_t toHash() {
        size_t hash1 = point1.toHash();
        size_t hash2 = point2.toHash();
        
        return hash1 ^ hash2;
    }
}

// Class representing an arc to be used as an AVL tree node
class Arc {
    Point point;
    Arc left; // left child node
    Arc right; // right child node
    Arc prev; // arc left of this arc
    Arc next; // arc right of this arc
    Arc parent;
    int height;
    int balanceFactor;

    this(Point point) {
        this.point = point;
    }
}

// Class for a Voronoi diagram
class VoronoiDiagram {
    LineSegment[] edges;
    Point[] sites;

    this(LineSegment[] edges, Point[] sites) {
        this.edges = edges;
        this.sites = sites;
    }
}

// Comparator function for points
int comparePoints(const ref Point a, const ref Point b) {
    if (a.y < b.y) 
    {
        return 1;
    }
    else if (a.y == b.y) 
    {
        if (a.x < b.x) 
        {
            return 1;
        }
    }
    return 0;
}

// Returns a new point (vector) representing the difference between two vectors
Point sub(const Point a, const Point b) {
    return new Point(a.x - b.x, a.y - b.y);
}

// Returns the dot product of two vectors
double dotProduct(const Point a, const Point b) {
    return a.x * b.x + a.y * b.y;
}

// Returns the 2D cross product of two vectors
double crossProduct(const Point a, const Point b) {
    return a.x * b.y - a.y * b.x;
}

// Returns the circumcenter of the triangle formed by three points
Point circumcenter(const Point p0, const Point p1, const Point p2) {
    Point A = sub(p1, p0);
    Point B = sub(p2, p1);

    if (crossProduct(A, B) == 0) { // Points are collinear
        return new Point(float.nan, float.nan);
    }

    double x, y;

    // Perpendicular slopes
    double m1 = p1.y != p0.y ? -(p1.x - p0.x) / (p1.y - p0.y) : double.infinity;
    double m2 = p2.y != p1.y ? -(p2.x - p1.x) / (p2.y - p1.y) : double.infinity;

    // Midpoints
    double x1 = (p0.x + p1.x) / 2.0;
    double y1 = (p0.y + p1.y) / 2.0;
    double x2 = (p1.x + p2.x) / 2.0;
    double y2 = (p1.y + p2.y) / 2.0;

    if (m1 == double.infinity) { // Infinite slope
        y = m2 * (x1 - x2) + y2;
        return new Point(x1, y);
    }

    if (m2 == double.infinity) {
        y = m1 * (x2 - x1) + y1;
        return new Point(x2, y);
    }

    double t = (m2 * (x1 - x2) + y2 - y1) / (m1 - m2); // Parametric value
    x = t + x1;
    y = (m1 * t) + y1;

    return new Point(x, y);
}

// Returns the x-coordinate of the intersection of two parabolas defined by left and right foci, and having the same directrix (sweepline)
double parabolaIntersect(const Point left, const Point right, const double sweepline) {
    if (left.y == right.y) {
        return (left.x + right.x) / 2.0; // midpoint
    }

    if (left.y == sweepline) { // left point forms a degenerate arc
        return left.x;
    }
    
    if (right.y == sweepline) { // right point forms a degenerate arc
        return right.x;
    }

    double sign = left.y < right.y ? -1.0 : 1.0;
    
    double h = left.x;
    double f = left.y;
    double h2 = right.x;
    double f2 = right.y;
    
    double m = -(h2 - h) / (f2 - f);
    double x1 = (h2 + h) * 0.5;
    double y1 = (f2 + f) * 0.5;
    
    // Values to be used in the quadratic formula
    double B = -2.0 * (h + m * (f - sweepline));
    double C = (h * h) - (f - sweepline) * (2.0 * (y1 - (m * x1)) - f - sweepline);

    double discriminant = sqrt(max(0.0, B * B - 4.0 * C));

    return 0.5 * (-B + sign * discriminant);
}

// Returns a bool indicating whether a circle event at the given arc is valid
bool isCircleEvent(const Arc current, ref double eventY)
{
    if (!current.prev || !current.next)
    {
        return false;
    }
    
    // To ensure correct orientation
    auto u = sub(current.point, current.prev.point);
    auto v = sub(current.next.point, current.point);

    if (crossProduct(u, v) <= 0)
    {
        return false;
    }

    Point p = circumcenter(current.point, current.prev.point, current.next.point);
    eventY = p.y + distance(p, current.point);
    return true;
}

// Returns the y-coordinate corresponding to the given x-coordinate, of an arc defined by a focus and a directrix (sweeplineY)
double findYFromArc(const Point focus, const double sweeplineY, double x) {
    double h = focus.x;
    double k = (focus.y + sweeplineY) / 2.0;
    double f = focus.y;
    double y = ((x - h) * (x - h)) / (4.0 * (f - k)) + k;

    return y;
}

// Returns the Euclidean distance between two points
double distance(const Point a, const Point b) {
    double dx = b.x - a.x;
    double dy = b.y - a.y;
    return sqrt(dx * dx + dy * dy);
}

// Comparator function for point pairs
bool comparePairLengths(ref PointPair pair1, ref PointPair pair2) {
    double distance1 = distance(pair1.point1, pair1.point2);
    double distance2 = distance(pair2.point1, pair2.point2);

    if (distance1 > distance2) {
        return true;
    }
    return false;
}

// Returns the perpendicular slope of the line formed by a point pair
double perpendicularSlope(const PointPair line)
{
    if (line.point2.x - line.point1.x == 0.0)
    {
        return 0.0;
    }
    else
    {
        double lineSlope = (line.point2.y - line.point1.y) / (line.point2.x - line.point1.x);
        if (lineSlope != 0.0)
        {
            return -1.0 / lineSlope;
        }
        return double.infinity;
    }
}

// Returns the radian angle between two vectors v1 and v2
double angleBetweenVectors(const Point v1, const Point v2) {
    Point origin = new Point(0, 0);
    double v1Magnitude = distance(origin, v1);
    double v2Magnitude = distance(origin, v2);
    double dotProduct = dotProduct(v1, v2);
    double acosValue = dotProduct / (v1Magnitude * v2Magnitude);

    // In rare cases, floating-point errors cause acosValue to be slightly outside of the acos range
    if (acosValue > 1.0) {
        return acos(1.0);
    } else if (acosValue < -1.0) {
        return acos(-1.0);
    } else {
        return acos(dotProduct / (v1Magnitude * v2Magnitude));
    }
}

// Returns two unit vectors with opposite slopes (antiparallel vectors)
auto getOpposingVectors(double slope) {
    Point v1;
    Point v2;

    if (slope != double.infinity) {
        v1 = new Point(1, slope);
        v2 = new Point(-1, -slope);
    } else {
        v1 = new Point(0, 1);
        v2 = new Point(0, -1);
    }

    return [v1, v2];
}

// Clips the endpoints of a line segment using the Liang-Barsky algorithm
bool clipLine(ref LineSegment line, double minX, double minY, double maxX, double maxY) {
    auto x1 = line.v1.x;
    auto y1 = line.v1.y;
    auto x2 = line.v2.x;
    auto y2 = line.v2.y;

    auto dx = x2 - x1;
    auto dy = y2 - y1;

    // Parametric range from t1 (enter) to t2 (leave)
    float t1 = 0.0f;
    float t2 = 1.0f;

    float[] pValues = [-dx, dx, -dy, dy];
    float[] qValues = [x1 - minX, maxX - x1, y1 - minY, maxY - y1];

    foreach(i, p; pValues) {
        if (p == 0) { // Line is parallel to the boundary
            if (qValues[i] < 0) { // Line is outside the boundary
                return false;
            }
        } else {
            float t = qValues[i] / p;

            // Update parametric range
            if (p < 0) {
                t1 = max(t1, t);
            } else {
                t2 = min(t2, t);
            }
        }
    }

    // Interval is invalid
    if (t1 > t2) {
        return false;
    }

    // Update the line segment
    if (t1 > 0) {
        line.v1.x = x1 + t1 * dx;
        line.v1.y = y1 + t1 * dy;
    }
    if (t2 < 1) {
        line.v2.x = x1 + t2 * dx;
        line.v2.y = y1 + t2 * dy;
    }

    return true;
}

// Returns a bool indicating whether a given point is within the given x- and y-bounds
bool pointOutsideBox(Point point, double minX, double minY, double maxX, double maxY) {
    return (point.x < minX || point.x > maxX || point.y < minY || point.y > maxY);
}
