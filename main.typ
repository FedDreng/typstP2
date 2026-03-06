#import "@preview/classic-aau-report:0.3.1": (
  appendix, backmatter, chapters, mainmatter, project,
)
#import "setup/macros.typ": *

#show: project.with(
  meta: (
    project-group: "cs-26-sw-2-08",
    participants: (
      "Ahmed Abdiqader Abdullahi",
      "Emil Vilhelm Magnusen Bille",
      "Frederik Damgaard Veng",
      "Frederik Peter Bräuner",
      "Kasper Boysen Hansen",
      "Magnus Tærsker Tronhus",
      "Viktor Lundkjær Rasmussen"
    ),
    supervisors: "Daniele Toller",
    field-of-study: "Computer Science",
  skip-double: false),
    // specify if not a semester project
    // project-type: "Bachelor Project"
    
  en: (
    title: "Authorization in File Sharing",
    theme: "...",
    abstract: [#lorem(50)],
    // NOTE: department and department-url can be set for BOTH en and dk
    // the defaults are the department of CS
    // department: "Department of Computer Science",
    // department-url: "https://www.cs.aau.dk",
  ),
  margins: (inside: 2.5cm, outside: 2.5cm),
)
#include "chapters/preface.typ"

#outline(depth: 2)

// use `show: mainmatter.with(skip-double: false)` to omit double page skips
// the same syntax appylies to 'chapters', 'backmatter' and 'appendix'.
#show: mainmatter.with(skip-double: false)

#show selector(<nonumber>): set heading(numbering: none)
#include "chapters/introduction.typ"

#show: chapters.with(skip-double: false)
#include "chapters/1. problem-analysis/1. background.typ"
#include "chapters/1. problem-analysis/2. State-of-the-art.typ"

// in the backmatter, the chapter numbers are removed again
// show the references here, along with other backmatter content, like a list of acronyms
#show: backmatter.with(skip-double: false)
#include "chapters/conclusion.typ"

// Try to keep it limited to words used a lot
#glossary(title: "List of Acronyms")
- "ACL" - Access Control List
- "MAC" - Mandatory Access Control
- "RBAC" - Role Based Access Control
- "GBAC" - Graph Based Access Control
- "ReBAC" - Relation Based Access Control
- "ABAC" - Attribute Based Access Control
- "DAC" - Discretionary Access Control
- "NDAC" - Non Discretionary Access Control
- "ERD" - Entity Relationship Diagram
- "SRM" - Server-Side Reference Monitor
- "CRM" - Client-Side Reference Monitor
//software
- "IDE" - Internal Development Environment
- "GUI" - Graphical User Interface
- "App" - Applications
//Laws
- "GDPR" - General Data Protection Regulations
- "WCAG" - Web Content Accessibility Guidelines


#bibliography("references.bib", title: "References")

#show: appendix
#set figure(numbering: n => [A.#n])
#include "appendices/scripting.typ"
