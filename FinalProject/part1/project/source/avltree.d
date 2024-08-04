module avltree;

import std.algorithm;
import std.stdio;

import util;

// Class representing a modified AVL tree of parabolic arcs. This tree allows for
// in-order insertion, deletion, and searching of arcs by x-coordinate.
class AVLTree {
    Arc root;
    double sweeplineY;

    this(Arc root) {
        this.root = root;
    }

    void insertSuccessor(Arc arc, Arc prev) {
        if (prev.next) {
            prev.next.prev = arc;
            arc.next = prev.next;
        }
        arc.prev = prev;
        prev.next = arc;

        if (!prev.right) {
            prev.right = arc;
            arc.parent = prev;
        } else {
            Arc curr = prev.right;

            while (curr.left) {
                curr = curr.left;
            }

            curr.left = arc;
            arc.parent = curr;
        }
        updateTree(arc);
    }

    void erasePointers(Arc arc) {
        if (arc.prev && arc.next) {
            arc.prev.next = arc.next;
            arc.next.prev = arc.prev;
        } else if (arc.prev) {
            arc.prev.next = null;
        } else if (arc.next) {
            arc.next.prev = null;
        }
        arc.prev = null;
        arc.next = null;
    }

    void erase(Arc arc) {
        if (!arc.left && !arc.right) {
            if (arc.parent) {
                if (arc.parent.left == arc) {
					arc.parent.left = null;
                } else if (arc.parent.right == arc) {
					arc.parent.right = null;
                }
                erasePointers(arc);
                updateTree(arc.parent);
                arc.parent = null;
            } else {
                root = null;
            }
        } else if (arc.left && arc.right) {
            Arc curr = arc.right;
            while (curr.left) {
                curr = curr.left;
            }

            auto tempArcLeft = arc.left;
            auto tempArcRight = arc.right;
            auto tempArcParent = arc.parent;
            if (arc.right == curr) {
                arc.parent = curr;
                arc.right = curr.right;
                curr.right = arc;
            } else {
                arc.parent = curr.parent;
                arc.right = curr.right;
                curr.right = tempArcRight;
                arc.parent.left = arc;
            }
            arc.left = curr.left;
            curr.left = tempArcLeft;
            curr.parent = tempArcParent;

            if (arc.right) {
                arc.right.parent = arc;
            }

            curr.left.parent = curr;
            curr.right.parent = curr;

            if (curr.parent) {
                if (curr.parent.left == arc) {
                    curr.parent.left = curr;
                } else if (curr.parent.right == arc) {
                    curr.parent.right = curr;
                }
            } else {
                root = curr;
            }
            updateArc(arc);
            updateArc(curr);
            erase(arc);
        } else if (arc.left) {
            if (arc.parent) {
                if (arc.parent.left == arc) {
					arc.parent.left = arc.left;
                } else if (arc.parent.right == arc) {
					arc.parent.right = arc.left;
                }
                arc.left.parent = arc.parent;
                updateTree(arc.parent);
                arc.parent = null;
            } else {
                root = arc.left;
                arc.left.parent = null;
            }
            erasePointers(arc);
            arc.left = null;
        } else if (arc.right) {
            if (arc.parent) {
                if (arc.parent.left == arc) {
					arc.parent.left = arc.right;
                } else if (arc.parent.right == arc) {
					arc.parent.right = arc.right;
                }
                arc.right.parent = arc.parent;
                updateTree(arc.parent);
                arc.parent = null;
            } else {
                root = arc.right;
                arc.right.parent = null;
            }
            erasePointers(arc);
            arc.right = null;
        }
    }

    Arc findArcByX(double x) {
        Arc curr = root;
        while (curr) {
            double leftBreakpoint = curr.prev ? parabolaIntersect(curr.prev.point, curr.point, sweeplineY) : -double.infinity;
            double rightBreakpoint = curr.next ? parabolaIntersect(curr.point, curr.next.point, sweeplineY) : double.infinity;

            if (leftBreakpoint <= x && x <= rightBreakpoint) {
                return curr;
            }
            
            if (x < leftBreakpoint) {
                if (curr.left) {
                	curr = curr.left;
                } else {
                    break;
                }
            }
            
            if (x > rightBreakpoint) {
                if (curr.right) {
                	curr = curr.right;
                } else {
                    break;
                }   
            }
        }

        return new Arc(new Point(float.nan, float.nan));
    }
    
    void rotateLeft(Arc arc) {
        if (arc.parent) {
            if (arc.parent.left == arc) {
                arc.parent.left = arc.right;
            } else if (arc.parent.right == arc) {
                arc.parent.right = arc.right;
            }
            arc.right.parent = arc.parent;
        } else {
            root = arc.right;
            arc.right.parent = null;
        }
        arc.parent = arc.right;
        if (arc.right.left) {
            arc.right.left.parent = arc;
            arc.right = arc.right.left;
            arc.parent.left = arc;
        } else {
            arc.right.left = arc;
            arc.right = null;
        }
        
        updateArc(arc);
    }

    void rotateRight(Arc arc) {
        if (arc.parent) {
            if (arc.parent.left == arc) {
                arc.parent.left = arc.left;
            } else if (arc.parent.right == arc) {
                arc.parent.right = arc.left;
            }
            arc.left.parent = arc.parent;
        } else {
            root = arc.left;
            arc.left.parent = null;
        }
        arc.parent = arc.left;
        if (arc.left.right) {
            arc.left.right.parent = arc;
            arc.left = arc.left.right;
            arc.parent.right = arc;
        } else {
            arc.left.right = arc;
            arc.left = null;
        }
        
        updateArc(arc);
    }

    void rotateRightLeft(Arc arc) {
        rotateRight(arc.right);
        rotateLeft(arc);
    }

    void rotateLeftRight(Arc arc) {
        rotateLeft(arc.left);
        rotateRight(arc);
    }
    
    auto calculateLRHeight(Arc arc) {
        int leftHeight;
            int rightHeight;
            if (arc.left is null) {
                leftHeight = 0;
            } else {
                leftHeight = arc.left.height;
            }
            
            if (arc.right is null) {
                rightHeight = 0;
            } else {
                rightHeight = arc.right.height;
            }
        return [leftHeight, rightHeight];
    }
    
    void updateArc(Arc arc) {
        auto LRHeights = calculateLRHeight(arc);
        arc.height = 1 + max(LRHeights[0], LRHeights[1]);
        arc.balanceFactor = LRHeights[0] - LRHeights[1];
    }
    
    void updateTree(Arc arc) {
        Arc curr = arc;
        while(true) {
            updateArc(curr);
            if (curr.balanceFactor > 1) {
                if (curr.left.balanceFactor < 0) {
                    rotateLeftRight(curr);
                } else if (curr.left.balanceFactor >= 0) {
                    rotateRight(curr);
                }
            } else if (curr.balanceFactor < -1) {
                if (curr.right.balanceFactor <= 0) {
                    rotateLeft(curr);
                } else if (curr.right.balanceFactor > 0) {
                    rotateRightLeft(curr);
                }
            }
            
            if (curr == root) {
				return;
            }
            
   			curr = curr.parent;
        }
    }
}