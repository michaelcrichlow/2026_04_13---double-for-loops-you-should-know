package test

import "base:intrinsics"
import "core:fmt"
import "core:mem"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:math"
import "core:sys/windows"
import "core:time"
import "core:unicode"
import "core:reflect"
import "core:os"
import "core:encoding/json"
import p_str "python_string_functions"
import p_list "python_list_functions"
import p_int "python_int_functions"
import p_float "python_float_functions"
import p_heap "python_heap_functions"
import p_rand "python_random_functions"
import re "python_regex_functions"
import p_deque "python_deque_functions"
// print :: fmt.println
// printf :: fmt.printf

// DEBUG_MODE :: true

main2 :: proc() {

    when DEBUG_MODE {
        // tracking allocator
        track: mem.Tracking_Allocator
        mem.tracking_allocator_init(&track, context.allocator)
        context.allocator = mem.tracking_allocator(&track)

        defer {
            if len(track.allocation_map) > 0 {
                fmt.eprintf(
                    "=== %v allocations not freed: context.allocator ===\n",
                    len(track.allocation_map),
                )
                for _, entry in track.allocation_map {
                    fmt.eprintf("- %v bytes @ %v\n", entry.size, entry.location)
                }
            }
            if len(track.bad_free_array) > 0 {
                fmt.eprintf(
                    "=== %v incorrect frees: context.allocator ===\n",
                    len(track.bad_free_array),
                )
                for entry in track.bad_free_array {
                    fmt.eprintf("- %p @ %v\n", entry.memory, entry.location)
                }
            }
            mem.tracking_allocator_destroy(&track)
        }

        // tracking temp_allocator
        track_temp: mem.Tracking_Allocator
        mem.tracking_allocator_init(&track_temp, context.temp_allocator)
        context.temp_allocator = mem.tracking_allocator(&track_temp)

        defer {
            if len(track_temp.allocation_map) > 0 {
                fmt.eprintf(
                    "=== %v allocations not freed: context.temp_allocator ===\n",
                    len(track_temp.allocation_map),
                )
                for _, entry in track_temp.allocation_map {
                    fmt.eprintf("- %v bytes @ %v\n", entry.size, entry.location)
                }
            }
            if len(track_temp.bad_free_array) > 0 {
                fmt.eprintf(
                    "=== %v incorrect frees: context.temp_allocator ===\n",
                    len(track_temp.bad_free_array),
                )
                for entry in track_temp.bad_free_array {
                    fmt.eprintf("- %p @ %v\n", entry.memory, entry.location)
                }
            }
            mem.tracking_allocator_destroy(&track_temp)
        }
    }

    // main work
    print("Hello from Odin!")
    windows.SetConsoleOutputCP(windows.CODEPAGE.UTF8)
    start: time.Time = time.now()

    // code goes here
    // ----------------------------------------------------------------------------------------------------------------

    // Double for loops you should know

    // (1.) All Contiguous Subarrays - Slice Notation focus (exhaustive, brute-force)
    //      Baseline O(n^2) approach
    arr := []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}
    N := len(arr)

    for i in 0 ..< N {
        for j in i+1 ..< N+1 {
            // print(arr[i:j])
        }
    }

    // (2.) All Unique Pairs of Indices - Index focus
    //      (just drop the end point of both for loops by 1 from (1.) above)
    for i in 0 ..< N - 1 {
        for j in i+1 ..< N {
            // print(i, j)
        }
    }

    matrix_example := [][]int{
        {1, 2, 3, 4},
        {5, 6, 7, 8},
        {9, 10, 11, 12},
    }

    WIDTH  := len(matrix_example[0])     // 4
    HEIGHT := len(matrix_example)        // 3

    // (3.)  2D Array Traversal (Row-Major) - Index focus
    for i in 0 ..< HEIGHT {
        for j in 0 ..< WIDTH {
            // print(matrix_example[i][j])
        }
    }

    // (3a.)  2D Array Traversal (Column-Major) - Index focus
    //       (Just swap the positions of the for loops from (3.) above)
    for j in 0 ..< WIDTH {       // <--- These two lines...
        for i in 0 ..< HEIGHT {  // <--- ...swapped places.
            // print(matrix_example[i][j])
        }
    }

    // (4.) 1D Array as 2D Grid (Flattened Traversal)
    //      Essential for Tilemaps and Image Processing
    //      Basically a 1D array that you pretend is a 2D array
    flat_grid := []int{
        1, 2, 3, 4,
        5, 6, 7, 8,
        9, 10, 11, 12,
    }

    WIDTH_0  := 4
    HEIGHT_0 := 3

    for y in 0 ..< HEIGHT_0 {
        for x in 0 ..< WIDTH_0 {
            // index := (y * WIDTH_0) + x
            // print(flat_grid[index])
        }
    }


    // (5.) Prefix Comparison (Backward-Looking Logic)
    //      Foundation for Dynamic Programming and History-based logic
    //      (compare each value to all the values before it)
    nums := []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}
    M := len(nums)

    for i in 1 ..< M {
        for j in 0 ..< i {
            // i is the "current" element
            // j is every "previous" element
            // print(nums[i], nums[j])
        }
    }

    // (6.) Gap-Based / Interval Traversal
    //      Essential for: Interval DP, Palindromes, and Optimal Binary Search Trees
    _arr := []int{10, 20, 30, 40}
    _N := len(_arr)

    for g in 0 ..< _N {          // 'g' is the gap (distance between i and j)
        for i in 0 ..< _N - g {  // 'i' is the start index
            j := i + g          // 'j' is the end index
            
            // This visits:
            // (0,0), (1,1), (2,2), (3,3) -> Gap 0
            // (0,1), (1,2), (2,3)        -> Gap 1
            // (0,2), (1,3)               -> Gap 2
            // (0,3)                      -> Gap 3
            print(i, j)
        }
    }

    
    // ----------------------------------------------------------------------------------------------------------------

    elapsed: time.Duration = time.since(start)
    print("Odin took:", elapsed)


}
// END MAIN
// ----------------------------------------------------------------------------------

/*
(1.) OUTPUT:

[1]
[1, 2]
[1, 2, 3]
[1, 2, 3, 4]
[1, 2, 3, 4, 5]
[1, 2, 3, 4, 5, 6]
[1, 2, 3, 4, 5, 6, 7]
[1, 2, 3, 4, 5, 6, 7, 8]
[1, 2, 3, 4, 5, 6, 7, 8, 9]
[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
[2]
[2, 3]
[2, 3, 4]
[2, 3, 4, 5]
[2, 3, 4, 5, 6]
[2, 3, 4, 5, 6, 7]
[2, 3, 4, 5, 6, 7, 8]
[2, 3, 4, 5, 6, 7, 8, 9]
[2, 3, 4, 5, 6, 7, 8, 9, 10]
[3]
[3, 4]
[3, 4, 5]
[3, 4, 5, 6]
[3, 4, 5, 6, 7]
[3, 4, 5, 6, 7, 8]
[3, 4, 5, 6, 7, 8, 9]
[3, 4, 5, 6, 7, 8, 9, 10]
[4]
[4, 5]
[4, 5, 6]
[4, 5, 6, 7]
[4, 5, 6, 7, 8]
[4, 5, 6, 7, 8, 9]
[4, 5, 6, 7, 8, 9, 10]
[5]
[5, 6]
[5, 6, 7]
[5, 6, 7, 8]
[5, 6, 7, 8, 9]
[5, 6, 7, 8, 9, 10]
[6]
[6, 7]
[6, 7, 8]
[6, 7, 8, 9]
[6, 7, 8, 9, 10]
[7]
[7, 8]
[7, 8, 9]
[7, 8, 9, 10]
[8]
[8, 9]
[8, 9, 10]
[9]
[9, 10]
[10]
*/


/*
(2.) OUTPUT: 

0 1
0 2
0 3
0 4
0 5
0 6
0 7
0 8
0 9
1 2
1 3
1 4
1 5
1 6
1 7
1 8
1 9
2 3
2 4
2 5
2 6
2 7
2 8
2 9
3 4
3 5
3 6
3 7
3 8
3 9
4 5
4 6
4 7
4 8
4 9
5 6
5 7
5 8
5 9
6 7
6 8
6 9
7 8
7 9
8 9
*/

/*
(3.) OUTPUT:

1
2
3
4
5
6
7
8
9
10
11
12
*/

/*
(3a.) OUTPUT:

1
5
9
2
6
10
3
7
11
4
8
12
*/

/*
(4.) OUTPUT:

1
2
3
4
5
6
7
8
9
10
11
12
*/

/*
(5.) OUTPUT:

2 1
3 1
3 2
4 1
4 2
4 3
5 1
5 2
5 3
5 4
6 1
6 2
6 3
6 4
6 5
7 1
7 2
7 3
7 4
7 5
7 6
8 1
8 2
8 3
8 4
8 5
8 6
8 7
9 1
9 2
9 3
9 4
9 5
9 6
9 7
9 8
10 1
10 2
10 3
10 4
10 5
10 6
10 7
10 8
10 9
*/

/*
(6.) OUTPUT:

0 0
1 1
2 2
3 3
0 1
1 2
2 3
0 2
1 3
0 3
*/
