## Overview

The enhanced artifact is a Flutter inventory management application (previously Kotlin before the artifact one enhancement) developed as part of CS-360, which allows users to track products based on product name and product quantity. As such, the primary goal of this project enhancement was to create a persistent SQLite data layer, as opposed to a memory-based store used in previous versions, along with Supabase-backed authentication to provide users with the ability to log in, sign up, and log out, as opposed to the pre-existing UI only login screen of the original project.

## Artifact Selection

I chose to use this artifact due to the fact that in prior versions of the app, the user's data was lost each time the app terminated. As such I hope to demonstrate the skills of a database developer: defining schema, construction of parameterized queries, creation of a sortable query interface, and the secure deletion of records via the utilization of bound arguments. This, along with providing the user with a working login screen, demonstrates an understanding of mobile architecture design, persistence design, and integration with a backend system.

## Course Outcomes

For the course outcomes, the most applicable to this enhancement is outcome four, which uses SQLite, parameterized queries and the singleton pattern to achieve some real persistence, and outcome two, where the rationale behind the decisions taken is documented in comments. Partially, outcome three is satisfied because of discussion on schema versioning vs indexing. Outcome five is partially satisfied due to security aspects. The queries are all done using parameter binding preventing SQL injections, and there is also an authentication mechanism protecting users' data from being accessed. This covers the possible vulnerabilities of this particular program but does not cover general security issues. Outcome one is not covered since there was no group work.

## Feedback and Iteration

Feedback on this enhancement confirmed the work met expectations, so iteration came primarily from self-review, where I verified that every query used bound parameters rather than string concatenation and corrected places where raw database results had not been converted to typed objects.

## Reflection

As a result of this project, I have gained knowledge regarding how Flutter's SQLite plugin manages the initialization of databases, and how to utilize the singleton pattern to ensure that only a single connection is created and utilized throughout calls to different methods. The two most significant challenges experienced while developing this portion of the project were: first, converting raw results returned from the database query into typed model objects and second, ensuring that SQL statements remained safely parameterized. In addition to developing a working Auth system utilizing Supabase, I became knowledgeable about listening for reactive auth state through streams versus manually navigating through screens. In general, the development process reiterated the importance of maintaining separation of storage concerns from UI logic, while highlighting how the implementation of new database methods retains its simplicity when properly abstracted, albeit with occasionally challenging integration with the rest of the application.