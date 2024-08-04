module voronoi;

import std.algorithm;
import std.container;
import std.math;
import std.stdio;

import util;
import avltree;

// Window bounds
int windowX = 1000;
int windowY = 700;

// Generates a list of edges corresponding to the voronoi diagram of the given points
auto voronoiDiagram(Point[] points)
{
    Edge[PointPair] edges;
    Edge[] completedEdges;
    Event[] events_;
    auto events = heapify!"a > b"(events_);

    void checkCircleEvent(Arc arc)
    {
        double circleEventY;
        if (isCircleEvent(arc, circleEventY))
        {
            events.insert(new Event(circleEventY, EventType.CIRCLE, -1, arc));
        }
    }

    void extendEdge(PointPair pointPair, ref Point direction, Point oppositePoint, Point endpoint)
    {
        if (edges[pointPair].fromVertex) // the edge has already been extended, and extending the edge to a different vertex would complete it
        {
            edges[pointPair].end = endpoint;
            direction.x = -direction.x; // the direction is reversed to point outwards from the endpoint
            direction.y = -direction.y;
            completedEdges ~= edges[pointPair];
            edges.remove(pointPair);
        }
        else
        {
            Edge edge = edges[pointPair];
            edge.start = endpoint;
            edge.fromVertex = true;
            if (edge.start.x == edge.end.x && edge.start.y == edge.end.y)
            { // case: edge formed when site was on a circle event (three points formed a right triangle, with the site as a vertex)     
                if (pointPair.point1.x == pointPair.point2.x) { // points are vertically aligned (sideways-pointing right triangle)
                    if (oppositePoint.x < pointPair.point1.x) {
                        direction = new Point(1, 0);
                    } else {
                        direction = new Point(-1, 0);
                    }
                } else {
                    auto slope = perpendicularSlope(pointPair);
                    auto oppVecs = getOpposingVectors(slope);

                    direction = oppVecs[0].y < 0 ? oppVecs[1] : oppVecs[0]; // direction must be positive in this case
                }
            }
            else
            {
                if (edge.end.y == -float.infinity)
                { // case: edge never formed - this happens when sites at the top share the same y-coordinate, forming parabolas that never intersect
                    edge.end.y = endpoint.y - 1; // place the end above the start (endpoint), ensuring the ray points upward
                }
                direction = new Point(edge.end.x - edge.start.x, edge.end.y - edge.start.y); // the direction vector from the origin
            }
            edge.direction = direction;
        }
    }

    void completeEdges()
    {
        foreach (key, edge; edges)
        {
            Point start;
            Point end;

            if (edge.direction)
            {
                start = edge.start;
                float scaleFactorX = 0.0f;
                float scaleFactorY = 0.0f;

                // Fix floating-point errors for vertical and horizontal edges
                if (abs(edge.direction.x) < 0.0001) {
                    edge.direction.x = 0;
                }

                if (abs(edge.direction.y) < 0.0001) {
                    edge.direction.y = 0;
                }

                if (edge.direction.y > 0) 
                {
                    scaleFactorY = (windowY - edge.end.y) / edge.direction.y;
                } 
                else if (edge.direction.y < 0) 
                {
                    scaleFactorY = -edge.end.y / edge.direction.y;
                }

                if (edge.direction.x > 0) 
                {
                    scaleFactorX = (windowX - edge.end.x) / edge.direction.x;
                } 
                else if (edge.direction.x < 0) 
                {
                    scaleFactorX = -edge.end.x / edge.direction.x;
                }

                // Out-of-bounds edges:
                if ((edge.start.x < 0 && edge.end.x < 0) || (edge.start.x > windowX && edge.end.x > windowX)) {
                    scaleFactorX = -scaleFactorX;
                }

                if ((edge.start.y < 0 && edge.end.y < 0) || (edge.start.y > windowY && edge.end.y > windowY)) {
                    scaleFactorY = -scaleFactorY;
                }

                float scale = max(scaleFactorX, scaleFactorY);

                end = new Point(edge.end.x + edge.direction.x * scale, edge.end.y + edge.direction.y * scale);
            }
            else
            { // Extend edge in both directions
                float slope = perpendicularSlope(key);
                if (slope != float.infinity)
                {
                    start = new Point(0, slope * -edge.start.x + edge.start.y);
                    end = new Point(windowX, slope * (windowX - edge.start.x) + edge.start.y);
                }
                else
                {
                    start = new Point(edge.start.x, 0);
                    end = new Point(edge.start.x, windowY);
                }
            }
            auto newEdge = new Edge(start, end, false);
            completedEdges ~= newEdge;
        }
    }

    auto nPoints = points.length;
    sort!((a, b) => comparePoints(a, b) > 0)(points);
    Arc temp = nPoints > 0 ? new Arc(points[0]) : null;
    auto beachline = new AVLTree(temp);

    for (int i = 1; i < nPoints; i++)
    {
        if (points[i].y == points[i - 1].y && points[i].y == points[0].y) // Point is at the top of the window
        {
            auto midpointX = (points[i].x + points[i - 1].x) / 2.0;
            auto startingYPoint = new Point(midpointX, -float.infinity);
            edges[new PointPair(points[i], points[i - 1])] = new Edge(startingYPoint, startingYPoint, false);

            Arc next = new Arc(points[i]);
            beachline.insertSuccessor(next, temp);
            temp = next;
        }
        else
        {
            events.insert(new Event(points[i].y, EventType.SITE, i, null));
        }
    }

    while (!events.empty())
    {
        auto event = events.front();
        events.popFront();
        int i = event.index;
        beachline.sweeplineY = event.y;

        if (event.type == EventType.SITE)
        {
            Point point = points[i];
            Arc arcAtX = beachline.findArcByX(point.x);

            Arc site = new Arc(point);
            beachline.insertSuccessor(site, arcAtX);

            Arc next = new Arc(arcAtX.point);
            beachline.insertSuccessor(next, site);

            float arcY = findYFromArc(arcAtX.point, event.y, point.x);
            Point intersection = new Point(point.x, arcY);
            PointPair pointPair = new PointPair(site.point, arcAtX.point);
            edges[pointPair] = new Edge(intersection, intersection, false);

            checkCircleEvent(arcAtX);
            checkCircleEvent(next);
        }
        else if (event.type == EventType.CIRCLE)
        {
            auto current = event.arc;
            auto prev = current.prev;
            auto next = current.next;

            if (!prev || !next)
            {
                continue;
            }

            auto center = circumcenter(prev.point, next.point, current.point);
            auto pointPair1 = new PointPair(current.point, prev.point);
            auto pointPair2 = new PointPair(current.point, next.point);
            Point prevDirection = edges[pointPair1].direction;
            Point nextDirection = edges[pointPair2].direction;

            extendEdge(pointPair1, prevDirection, next.point, center);
            extendEdge(pointPair2, nextDirection, prev.point, center);

            auto pointPair3 = new PointPair(prev.point, next.point);
            edges[pointPair3] = new Edge(center, center, true);
            auto slope = perpendicularSlope(pointPair3);
            auto oppVecs3 = getOpposingVectors(slope);
            float angleWithPrev1 = angleBetweenVectors(oppVecs3[0], prevDirection);
            float angleWithNext1 = angleBetweenVectors(oppVecs3[0], nextDirection);

            if (angleWithPrev1 + angleWithNext1 > PI)
            {
                edges[pointPair3].direction = oppVecs3[0];
            }
            else
            {
                edges[pointPair3].direction = oppVecs3[1];
            }

            beachline.erase(current);
            checkCircleEvent(prev);
            checkCircleEvent(next);
        }
    }

    completeEdges();
    return completedEdges;
}