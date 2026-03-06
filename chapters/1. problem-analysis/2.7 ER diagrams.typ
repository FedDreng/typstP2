
== Graph Theory Angle
As described earlier authorizations systems from a graph theory perspective can essentially be boiled down to the problem of whether or not a valid path exists. Mathematically this is described as a valid path exists if $v_1,v_2,...,v_k$ such that each $(v_i,v_(i+1)) \u{2208} E$ #cite(<Rosen2025-xk>). For example given a digraph $D = (V,E)$ where $V = {1,2,3,4} $ and $E = {(1,2),(2,3),(3,4)}$ a valid path exists from 1 to 4 as $v_i=1$  $(v_i,v_(i+1) \u{2208} E$. To search for the valid paths two standard algorithms are utilized these being DFS (depth-first-search) and BFS (breadth-first-search) #cite(<Everitt2015-js>). 

#figure( 
image("BFS-DFS-example.webp"), 
caption: [BFS-DFS example #cite(<Everitt2015-js>)],
)

when utilizing BFS to search for the valid path you search every child of the parent node before going down and repeating. As can be seen in the example above this means that when searching for 5 first it goes from 1\u{2192}2, 1\u{2192}3, 2\u{2192}4, 2\u{2192}5 where it finds 5 and stops. DFS when searching for the path goes as far down one path as possible before backtracking and then repeating hence in the example above the search for 5 becomes 1\u{2192}2, 2\u{2192}3, 3\u{2192}4, 3\u{2192}5, 3\u{2192}6, 2\u{2192}7 before the path is found. Both approaches to finding a path share the same time complexity being $Omicron(V+E)$ #cite(<Everitt2015-js>). However as is quite clear from the example if the graph is quite complex multiple path to the same vertex might exist and in such a case it is unlikely that DFS would find the shortest path. Thus if locating the shortest path is required utilizing BFS would be the best approach.

== ER Diagrams