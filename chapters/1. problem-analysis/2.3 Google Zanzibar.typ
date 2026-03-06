== Google Zanzibar
When discussing authorizations systems in the modern day, no system reaches the scale and influence of Google's Zanzibar system.
Zanzibar is Google's global authorization system that spans all of googles services, i.e. YouTube, Drive, Calendar, Maps and more. Historically, these systems maintained independent authorization logic, but since Google's services became increasingly interconnected, the need for a unified, cross-service system emerged. \ \ While Zanzibar also addresses complex distributed consistency challenges through the use of "_Zookies_", this section focuses specifically on its data model and relationship-based access control logic. \ \ Zanzibar uses ACLs to manage permissions and stores them as "relationship tuples", which can be thought of as simple statements like "_User X has Y Relation to Object Z_" @zanzibar. Zanzibar also includes a specific configuration language for developers to define the tuples, and to perform set-operations like union, exclusion and intersection on groups of access control policies, allowing for complex definitions. A definition of a tuple in Zanzibar looks like this:\ \
#align(center)[`project#owner@alice` (Alice owns the project) \
               `project#viewer@bob` (Bob is a viewer of the project)] \
Zanzibar also includes five API methods to allow applications and services to interact with the authorization system:

1. *Read* - Queries specific data or groups of data from the ACL
2. *Write* - Modify a single relationship tuple or all tuples related to an object
3. *Watch* - Monitor changes in relations or changes since previous call
4. *Check* - Verifies if a specific user has the required permissions to access an object.
5. *Expand* - Returns the complete user-set related to a specified relation for an object.

These methods make it possible for developers of Google's different services to use the authorization system effectively in different scenarios, systems and implementations. For example, the `WATCH` method allows clients to keep secondary indices of the tuples in Zanzibar and to maintain these with ease. @zanzibar 

#pagebreak()
The language of Zanzibar makes it possible to create complex access control policies by using operations like union to define them. Provided below is an example of a JSON snippet using the same namespace configuration logic as Zanzibar, although Zanzibar uses a different internal format.

#figure(
  caption: [JSON notation for Zanzibar ACL definition. All owners are editors, and all editors are viewers. Furthermore, all viewers of the parent folder are viewers of the document @permify2024zanzibar],
  ```JSON{
    "name": "document",
    "relations": {
        "owner": {},
        "editor": {
            "union": {
                "child": [
                    { "this": {} },
                    { "computed_userset": { "relation": "owner" } }
                ]
            }
        },
        "viewer": {
            "union": {
                "child": [
                    { "this": {} },
                    { "computed_userset": { "relation": "editor" } },
                    { "tuple_to_userset": {
                        "tupleset": { "relation": "parent" },
                        "computed_userset": { "relation": "viewer" }
                    }}
                ]
            }
        }
    }
}```
)

In this example, relations are defined based on other relations, making Zanzibar a powerful tool for complex policy modeling. One of the most important parts of this definition is the ```JSON "tuple_to_userset"``` snippet, which enables hierarchical permissions. It looks at the ```JSON "parent"``` of the document and determines that viewers of that parent object are also viewers of the document. This enables a folder-style hierarchy where Zanzibar traverses said hierarchy and determines correct access control decisions based on child-to-parent relations.

