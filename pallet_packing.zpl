
# CHIT Exercise 1 - Pallet Packing (2D Geometric Knapsack)
# Lecture 1, Slide 21-22

param L := 1200;   # pallet length
param W := 800;   # pallet width
param l := 325;      # box length
param w := 175;      # box width
param N := 16;  # max items (area upper bound)
param M := 1200;  # big-M

set I := {1 .. N};
set P := {<i,j> in I*I with i < j};

# Variables
var s[I] binary;              # select item i
var x[I] real >= 0 <= L;      # x-coordinate of bottom-left corner
var y[I] real >= 0 <= W;      # y-coordinate of bottom-left corner
var r[I] binary;              # rotation (1 = rotated 90 deg)

# Sequencing variables for non-overlap (big-M)
var p1[P] binary;  # i left of j
var p2[P] binary;  # i right of j
var p3[P] binary;  # i below j
var p4[P] binary;  # i above j

# Objective: maximize selected items
maximize obj: sum <i> in I: s[i];

# Boundary constraints (adjusted for rotation)
subto boundX: forall <i> in I:
    x[i] + l * (1 - r[i]) + w * r[i] <= L + M * (1 - s[i]);
subto boundY: forall <i> in I:
    y[i] + w * (1 - r[i]) + l * r[i] <= W + M * (1 - s[i]);

# Non-overlapping: for each pair, at least one separation must hold
subto noOverlapChoice: forall <i,j> in P:
    p1[i,j] + p2[i,j] + p3[i,j] + p4[i,j] >= s[i] + s[j] - 1;

subto sepLeft: forall <i,j> in P:
    x[i] + l * (1 - r[i]) + w * r[i] <= x[j] + M * (1 - p1[i,j]);
subto sepRight: forall <i,j> in P:
    x[j] + l * (1 - r[j]) + w * r[j] <= x[i] + M * (1 - p2[i,j]);
subto sepBelow: forall <i,j> in P:
    y[i] + w * (1 - r[i]) + l * r[i] <= y[j] + M * (1 - p3[i,j]);
subto sepAbove: forall <i,j> in P:
    y[j] + w * (1 - r[j]) + l * r[j] <= y[i] + M * (1 - p4[i,j]);
