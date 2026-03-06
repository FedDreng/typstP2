== Hybrid Authorization systems

To ensure that an authorization protocol suits the needs of the desires policies, it can be beneficial to combine different authorization models. Combining different models, creating a hybrid system, allows for unique access control relevant for different systems. A popular example of hybrid based access control (HyBAC), is the combination of RBAC and ABAC in an attempt to optimize authorization in smart home systems @Ameer2023. A HyBAC model utilizing RBAC and ABAC is suited for smart homes because it is crucial to determine the privileges of the user, which can easily be split into rigid roles in a household. Furthermore, the session attributes can be very useful, as it makes it possible to authorize certain actions only when a subject is connected to the internet from the home address. A use that combines the roles with the attributes could be that certain roles are only authorized certain privileges in defined time slots.
#figure(
  image("../images/HyBAC_SmartHome.jpg"), caption: [HyBAC model utilizing user roles and session attributes]
)

Another model, the Identity and Acces Model (IAM) implements the combination of RBAC and ABAC differently @Indu2016. The IAM takes several different factors as input to assign roles to subjects. These factors are subject attributes, object attributes, environmental conditions, organizational policies and entitlements defined through DAC. By combining these factors, the system creates roles with defined privileges, that are passed on to the application at access attempts. This is done by utilizing Security Assertion Markup Language 2.0 (SAML 2.0). The rules can be passed on as attributes in SAML 2.0, with a given name and value in a SAML 2.0 schema as seen on #ref(<SAML>).

SAML 2.0 is a secure single sign-on protocol, that can be used for authentication and authorization, without passing on user information apart from the attributes the user has been given, which roles in this case.
\
#figure(
caption: [SAML 2.0 schema of a role passed to an application as an attribute],
```XML
  <element name="Attribute" type="saml:AttributeType"/>
  <complexType name="AttributeType">
  <sequence>
  <element ref="saml:AttributeValue" minOccurs="0"
  maxOccurs="unbounded"/>
  </sequence>
  <attribute name="Name" type="string" use="required"/>
  <anyAttribute namespace="##other” processContents="lax"/>
  </complexType> 
```
) <SAML>

#pagebreak()
The IAM's main benefit is the simple implementation. The model gathers sufficient information in an un intrusive manner, which lowers the risks of a security breach. The AIM differs from the HyBAC model, in the way they combine different authorization models. The HyBAC model uses ABAC and RBAC sequentially to grant privileges, and the IAM takes properties of ABAC and DAC models, to dynamically assign roles.

These are examples of vastly different ways of combining different authorization models to create unique hybrid architectures. These hybrid authorization models can greater specify access policies, increasing security of the authorization protocol.
