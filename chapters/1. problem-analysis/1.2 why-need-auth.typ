== Why do we need Authorization?
The purpose of authorization is to ensure confidentiality and data integrity. It guarantees that only authorized subjects (which can be both users and programs) can access data. By limiting access to the data, the integrity of the data is upheld since third parties or potential bad actors don't have access to said data. \
It is important to differentiate the ? of authorization from the process of authentication. While the purpose of authorization is to determine _permissions_, the purpose of authentication is to determine _identity_. Authorization relies on an authentication process that can determine _who_ a subject is and, as a result of that, _what_ the subject can do.  
#pagebreak()

=== Modelling organization structures
A traditional organization reflects a distinct hierarchy between members. This can, for example, be in a school, where teachers outrank students, and the principal is at the top of the hierarchy. The same concept can be adapted for companies with a CEO at the top and managers over workers. Mirroring this hierarchy when designing Access Control systems could result in a more manageable system overall. An organization could be imagined as a tree-like structure, where the depth of the tree reflects the role of the subject.
#figure(
  image("../images/OrgStructureTree.jpg", width: 60%),
  caption: [A diagram for an organizations structure]
)
There are also distinct groups of roles to consider. Having a set of permissions for all managers is more easily maintainable than an individual set of permissions for each manager, especially when considering bigger, multinational organizations.\
The most important characteristics of organization structures boil down to representing a _hierarchy_ of _groups_ of personnel. 
==== GDPR
/* Frederik B. */
The General Data Protection Regulation (GDPR) is a European regulation whose purpose is to govern how organizations inside and outside of the EU handle European Union citizens' personal data @WhatIsGDPR. It makes sure that organizations are set to a certain standard with handling personal data and are held accountable for misusing or/and not handling the data properly. This makes it so that the personal data of EU-citizens is stored and handled correctly, and less likely to be misused @WhatIsGDPR. The GDPR sets an obligation for access control systems to adapt and change their systems, to being able to handle and process personal data compliant with GDPR's laws.@daoudagh2022gdpr
