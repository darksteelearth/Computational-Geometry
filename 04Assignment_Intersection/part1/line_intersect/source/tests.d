import util;

struct Rect{
    float x,y;
    float w,h;

    this(float _x, float _y, float _w, float _h){
        x = _x;
        y = _y;
        w = _w;
        h = _h;
    }
}

bool AABBTest(Rect r1, Rect r2){
    bool collisionX = r1.x + r1.w >= r2.x && r2.x + r2.w >= r1.x; // x-axis collision
    bool collisionY = r1.y + r1.h >= r2.y && r2.y + r2.h >= r1.y; // y-axis collision

    return collisionX && collisionY;
}

bool inRange(float value, float min, float max){
    return value >= min && value <= max;
}

bool PointInRectangle(Point p, Rect r){ 
    // Note: Screen space cooridnates put (0,0) in top-left.
    //       y-coordinate grows going downwards
    // o-------------->
    // |
    // |
    // |
    // |
    // |
    // v

    bool overlapX = inRange(p.x, r.x, r.x + r.w);
    bool overlapY = inRange(p.y, r.y, r.y + r.h);

    return overlapX && overlapY;
}

unittest{
    Rect r1 = Rect(2,2, 20, 10);
    Rect r2 = Rect(2,10, 20, 10);
    Rect r3 = Rect(4,20, 20, 10);

    assert(AABBTest(r1,r2),"r1 and r2 should intersect");
    assert(AABBTest(r2,r3),"r2 and r3 should intersect");
    assert(!AABBTest(r1,r3),"r1 and r3 should not intersect");


    Point p1 = Point(3,3);
    Point p2 = Point(5,5);
    Rect r4 = Rect(4,4,5,5);

    assert(!PointInRectangle(p1,r4),"p1 not in rectangle");
    assert(PointInRectangle(p2,r4),"Point not in rectangle");
}
