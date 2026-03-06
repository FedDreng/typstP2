== What types of Authorization systems exist?

=== DAC & NDAC
Discretionary Access Control (DAC) is an easily usable authorization tool, which allows an owner of a resource to control who has permission to perform different operations in their file, database or  document e.g. The operations can be such as view only, or allowing a user to edit. The user must supply sufficient identification to the system. Then the Access Control List (ACL) decides whether the user has the rights to access the specific resource.The ACL contains both user identities and the different privileges each user has been given
#cite(<NordLayer_Discretionary_Access_Control>).
#figure(
  image("../images/DAC egen figur.png", width: 70%),
  caption: [Model of Discretionary Access Control]
)

*Benefits and drawbacks of using DAC*
There are multiple variables when choosing DAC. Some of the benefits of DAC is flexibility, speed, efficiency, and its simplicity. The owner of a resource decides which users have what access to their resource, making it flexible for the owner to give only the required amount of access to a user. The access to a resource can easily be shared through DAC, as it is just the owner needing to grant permission to a user. Therefore, it is fast to give and take permissions from a user. Its efficiency and simplicity comes to show, through the distribution of privileges, as the owner can quickly and easily assign different privileges to users.

Since the owner of a resource is controlling, who has what privileges to the resource, it can be hard to monitor who has access to different files, which could become a security risk. Therefore it is also hard to maintain the ACL to a given resource. Since it is the owners responsibility, a bigger ACL can be harder to maintain. This makes DAC less secure, as users who no longer should have access to a document, still could be able to.


*Non Discretionary Access Control*
Non Discretionary Access Control (NDAC) is the opposite of DAC, where access is determined by predefined rules, policies, and attributes. As NDAC uses authorization as role based (RBAC) or security levels (MAC), this minimizes the risk of human errors, and therefore risk of security breach. The idea behind NDAC is to keep the access to the  object consistent, based on the user following the criteria of NDAC @UnderstandingNon-Discretionary-Access-Control.  
#pagebreak()

=== MAC
/* Frederik V. */
MAC is an acronym for "Mandatory Access Control". MAC is a central authority system, which means that a single PC separate from the user enforces all permissions and is typically used in applications such as military or government systems, due to its high security levels. //MANGLER GODE KILDER FOR NU, KOMMER SENERE :PRAY:

The original paper that outlined how MAC works, in a mathematical context, was a paper called 'Bell-LaPadula Model'/* kilde */. The paper came out in 1973, which also means it is newer than DAC.
\
//lil example (w.i.p.) (Bell and LaPadula (BPL))
//partially ordered pairs
$"ac"_1 = ("TS", {"Nuclear", "Navy"})$\
$"ac"_2 = ("TS", {"Nuclear"})$\
$"ac"_3 = ("C", {"Navy"})$

Since both $"ac"_1$ and $"ac"_2$ have the same security level it can be written $"ac"_1 >= "ac"_2$. Now, $"TS" > C$ (Top Secret, as to confidential). 

There are 2 major types of mandatory access controls:
1. *Multilevel* Security Systems
2. *Multilateral* Security Systems

*Multilevel Security Systems* uses a vertical hierarchy of security levels. In short, that means that a user can access anything which is below them in clearance level. It is useful for applications such as government/military solutions.
\
\ 
Meanwhile, *Multilateral Security Systems* also feature the vertical hierarchy of security levels, which we call classifications, but it also features a horizontal feature, which we call segments or domains. 
/*As there's two dimensions of classifications now, it means that the use is often used for applications where it requires access based on categories and the such.*/
Being that there's now a vertical and horizontal dimension, it means that it can be used for categories and the like instead of only working on a hierarchical structure.
The extra dimension can help it be more flexible, but the flexibility also introduces more room for errors.
\
\
To give an example of a multilevel security system, one can imagine the following structure:\
You are a nurse working in a hospital and need to have information on the patients you are working with, but not anything which you shouldn't need to know. If the Information is shown as a hierarchy about the patient such as:

#list(
  [*Level 4 - Highly confidential material*,
    #list(
      [Legal reports],
      [Information on people of importance],
    )
  ],
  [*Level 3 - Classified information*,
    #list(
      [Medication history],
      [Patient medical records],
    )
  ],
  [*Level 2 - Restricted*,
    #list(
      [Schedules for the hospital staff],
    )
  ],
  [*Level 1 - Public information*,
    #list(
      [Visiting hours],
      [Public health announcements or other public announcements],
    )
  ],
)


In that example, the nurse would probably be at a level 3, as they'd need access to things such as medication history to perform the best judgement. Meanwhile, a patient should not need to know about things such as Schedules for the hospital staff. It should also be made clear that the way this multilevel security system works is that the person get permission for all the levels which are lower than the persons too. Meaning, since the nurse is at level 3, the nurse would also know level 1/2 informations, just not anything above level 3.



=== RBAC & ReBAC
*Role-Based Access Control (RBAC)* is a security framework that is used to regulate how users interact with systems, applications, and sensitive information. Traditional access control assigns permissions directly to users #cite(<kuhn2010adding>), however, in large companies with hundreds or thousands of users, this becomes a management nightmare. If a user changes job role, administrators must manually revoke old permission and grant new ones. The solution here could be RBAC. Instead of assigning permission to individuals one by one, access is granted based on defined roles, within a company. The model below consists of four components: User, Role, Permission, and Sessions, which shows the active interaction, where a user operates under selected role and their permissions. It shows how access is managed trough specific functions like role assignment, which replaces users from direct access with role based access.#cite(<bertino2003rbac>)
#figure(
  image("../images/rbac.gif", width: 60%),
  caption: [The Flat RBAC Model ]
) 
*Relationship-Based Access Control (ReBAC)* is an advanced authorization framework that determines permission based on the specific connections between various entities. ReBAC uses a graph based approach to determine access, which allows complex logic like, "User A can edit file B, because they are member of folder C". This makes it well suited for modern systems that prioritize precise access control, hierarchical structure or social driven sharing models #cite(<hoagland_rebac_pangea>). Google's Zanzibar is viewed as a milestone for ReBAC, showing a efficient implementation even at a massive scale by implementing relations tuples to store permissions as simple, searchable connections. This structural change allowed Google to centralize authorization across  wide range of services, such as Youtube and Drive, creating a unified "central brain" for access control #cite(<permify2024zanzibar>).
#pagebreak()

=== ABAC
/* Frederik B. */
Attribute-Based Access Control (ABAC) is an authorization system that uses the attributes of users, resources, users actions, and the context to make dynamic decisions on whom should have access, to systems or different files @ABACcompleteGuide. The system is therefore sufficiently flexible, with whom can gain access. Since it takes who the user is, what resource are they trying to reach, what action are they attempting to do, what is the environment and the context to what they are trying to do @WhatIsABAC.

It is widely used in multiple sectors, like medical, finance, Defense/Government, cloud based applications, research and academia, and so on. 

#figure(
  image("../images/ABAC diagram.jpg", width: 60%),
  caption: [Diagram over how ABAC system grants or denies access]
) 

The attributes that is wanted for ABAC as  take into account before giving or denying access, can be customized, to fit the specific needs for a system that needs some kind of Access Control @WhatIsABAC. This also means that an ABAC system is more complex than other Access control systems, since someone need to manage and evaluate multiple attributes and conditions. The greater complexity in ABAC, also makes sure it has a higher level of security, since organizations who uses the system, can customize specific policies that fall in range with that the company wants. Also with a larger organization, the need to mange for example a lot of different roles in RBAC, is not needed with the specified attributes and conditions that is present in the whole organization @ABACmodern. ABAC's flexibility also makes it easier for organizations to include regulations like GDPR. Considering for ABAC has the ability to apply determined data-protection laws with specific compliance-driven policies into the system.