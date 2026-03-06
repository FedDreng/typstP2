== Authorization in a File Sharing context
As an example of how different Access Control systems perform in practice, we will look specifically at a file-sharing system. In this context, there are key aspects to consider when weighing the performance of different systems, as well as different scenarios in which a file-sharing system could be useful. \
An ordinary file-sharing system is structured as a tree, where root nodes represent drives, and child nodes are sub-folders nested inside parent folders, e.g., _Folder A_ is in _Marketing Drive_. This means that access decisions are rarely made on the file itself, but based on the relationship a user has to a parent folder, three or more levels up. 
#figure(
  image("../images/file-sharing_graph.jpg",
  width: 65%),
  caption: [A directed graph showing the structure of a file-sharing system.],
) <filesharing-graph>
This presents itself as useful in an organization, where the file structure mimics the structure of said organization. But file-sharing systems should accommodate private users too. It should be possible to share a single file with another user that is not necessarily in the same group as you, e.g., _Alice_ wants to share a wish list with _Bob_. These are the two main factors of file-sharing: direct sharing and grouping, whilst respecting the inheritance between nested folders, and the ownership of main folders. The next section will detail how this is possible when implementing specific Access Control systems.
#pagebreak()

=== Groups and Sharing with Inheritance and Ownership
When considering both key aspects of file-sharing, it becomes difficult to assess precisely what Access Control model to use. Considering the grouping in an organization, RBAC seems most straightforward. Roles based on the structure of the organization could be assigned to each user, and users would in this way be grouped accordingly @Bass_2023.
#figure(
  caption: [Example of RBAC structure],
```JS const user = {
  id = "Alice"
  role = "intern"
  group = "marketing_team"
}```)
This becomes problematic when deep nesting involving different groups occur. In that instance you end up defining an excessive number of roles, group, sharing, and the logic needs to consider the different nesting levels. This would make the logic hard to maintain and slow for big organizations. Furthermore, if _Alice_ has to share a document with someone from the _Engineering Team_, they would then get a role assigned for viewing a single file, which is inefficient. The system can be improved by mimicking the general structure of a file-sharing system with a ReBAC model. Here a relation between elements are set, and the logic checks whether the correct relation exists somewhere in the tree @zanzibar.
#figure(
  caption: [Example of ReBAC structure],
```JS const relations = [
  // Alice's relation to the group
  ["user:alice", "member", "group:marketing"]
  // the group's relation to the folder
  ["group:marketing", "owner", "folder:marketing_drive"]
  // the relation from a file to the folder
  ["project.pdf", "parent", "folder:marketing_drive"]
  // a direct relation to a specific file
  ["user:bob", "viewer", "project.pdf"]
]```) <RebAC_Example>
In a ReBAC model, access is determined by traversing the "graph" of relations (see #ref(<filesharing-graph>)). To determine if _Alice_ can access the _project_ file, the system follows the chain:
1. ```JS "project.pdf"``` has a parent folder ```JS "folder:marketing_drive"```
2. ```JS "folder:marketing_drive"``` has an owner ```JS "group:marketing"```
3. ```JS "user:alice"``` is a member of ```JS "group:marketing"```

Since this chain exists, the system determines that _Alice_ has access to the _project_ file. This model is highly flexible, allowing for broad inheritance, like in the previous group example, but also allowing for more granular control, such as assigning _Bob_ as a _viewer_ of the _project_ without granting him access to the drive (see #ref(<RebAC_Example>)). \ \
To further refine the security of such a system, we can integrate ABAC. While ReBAC defines _who_ has access, ABAC defines _under which conditions_ those permissions and relations apply. For instance, a policy might state that _Alice_ has access *only if* she is connected to the company network. By combining ReBAC's relations with ABAC's conditional constraints organizations can achieve a more robust and context-aware security system.

// In this example, an ACL could define that all members of the group that owns a drive have access, and the logic is more straightforward, since it can directly check which folder is the parent until it finds one with a relation to the user, then check the request against the ACL. This, in turn, makes it easier to share files directly with other people, as _Bob_ from _Team Engineering_ can now be directly assigned as a viewer of a specific file or folder. 
// Improving this concept could be adding support for ABAC in the system, meaning you could assign attributes to certain files or folders. This is useful when security is a main concern, e.g., an organization could allow _Alice_ access, *only if* she is connected to the company network. Combining different Access Control models to provide more stability and functionality for the user often results in a more effective solution in a wide variety of cases.