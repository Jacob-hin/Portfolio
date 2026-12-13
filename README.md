## Introduction

I had absolutely no programming background when I entered this program. All the things presented in this portfolio, such as databases, security and applications, were new to me. The main thing that I gained during the program is not solely the knowledge of programming but the ability to evaluate the quality of software (concurrent usage, recovery from restart, misuse protection, readability by others). This document describes what I have learned, the influence of courses and the relation of the rest of the documents.

## Project Improvement

The most impactful part of this portfolio was improvement of already created projects. Migration of the inventory application to Flutter from Kotlin, addition of a SQLite database and implementation of real authentication instead of fake authentication gave me a lot of insights. The most important insight was what should not be directly translated when migrating to another language: recreating the application in Flutter style instead of direct translation from Kotlin. This gave me a good idea of how to find commonalities when working with unknown technologies.

## Evaluating My Own Work

Another thing that I gained is a better understanding of how to evaluate my own work. Benchmarking of the MongoDB module, reduction of duplicate record numbers from 507 with concurrent insertions to zero using an atomic counter, and reduction of scanned records from 10,000 to the number of returned records with indexing for selective queries gave me a good understanding of the importance of measurements. Courses like CS 320 (Software Test, Automation, and QA) and CS 250 (Software Development Lifecycle) gave me an understanding of testing from different angles: testing for failures and the place of verification in the development lifecycle, which is very important. My goal is to become a software engineer working on backend systems and data-driven applications. This portfolio is meant to show that I am capable of doing so.

## Collaboration and Communication

In one of my classes we used Bitbucket and GitHub for collaboration and version control. In this class I went through all the aspects of collaborative version control like branch management to avoid conflicts, merging and dealing with merge conflicts and creating pull requests and commits which are easy to understand by other team members. This gave me insight into the collaborative aspect of version control, which is not present in a single-person project, the main point being that collaboration is all about making your work easy for others to understand and good commits and pull requests help your team members a lot. CS 255 (System Analysis and Design) gave me the ability to create designs which can be understood and acted upon by another team member. CS 340 (Client/Server Development) defined how the client and server communicate, allowing independent development and testing of the client and server. CS 255 was also the class where I learned to communicate technical decisions to non-technical people from understanding a stakeholder's requirement to designing and communicating the design back to the stakeholder. This was also helped by the narrative writing where I had to explain concepts like parameterized queries or how indexing affects the scaling of a query in a way which is easy to understand. This drove home that if you cannot explain a decision simply, then you probably do not understand it well.

## Algorithms and Measurement

The algorithm part of my work is primarily based on measurements. The best example is the MongoDB enhancement where I changed the scan and check record assignment to an atomic O(1) operation and added indexes to make selective queries not scan the whole collection. When the feedback on the enhancement requested actual data instead of claims, I did the benchmarking and measured the delta in duplicate count and records examined. CS 300 (Data Structures and Algorithms: Analysis and Design) provided me with the basics to understand these decisions, time complexity analysis and choosing an algorithm/data structure based on the problem.

## Full-Stack Development

The Flutter inventory application demonstrates the full-stack development from the data layer to the model layer to the UI layer using immutable data classes, a stateful async screen, and a singleton SQLite wrapper. The knowledge of schema and queries required for the SQLite part was gained in DAD 220 (Introduction to Structured Database Environments). The application development knowledge was gained in CS 360 (Mobile Architecture and Programming) and IT 145 (Foundation in Application Development). The knowledge of client-server development was gained in CS 465 (Full Stack Development I). All these courses give the full stack/backend development experience from schema to screen.

## Security

Security is addressed by addressing the actual attack surface of the application and not just as a check box. The Flutter application has authentication for each user's inventory, and all queries are done with bound parameters to avoid SQL injection. The MongoDB module has a unique index to ensure correctness at the database level instead of relying on correct updates of a common variable in all code paths. This approach of thinking about security and its impact was learned in CS 305 (Software Security), and I try to apply it to my code consistently.

## Conclusion

These projects complement each other. The Flutter inventory application is a full-stack software engineering project with persistence, a full application covering all layers, ported to a new platform and with proper authentication. The MongoDB CRUD module is an example of algorithmic and database-based problem solving with benchmarks to support the claims. These two projects together demonstrate backend and mobile development, data layer and UI layer, implementation and analysis. The rest of the documents describe the choices made for each project, the problems faced while enhancing the project and the results achieved.
