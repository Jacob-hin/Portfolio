## Overview

This artifact is a Python CRUD module using MongoDB to manage data within the AAC database. It was built during a prior course and provided insert, read, and update functionality for an animals collection. For this enhancement I expanded its original capabilities to include atomic sequence number generation and enforcement of uniqueness on assigned record numbers, and I added indexes to the button filters used by the UI. In order to make the improvement clear, I have used two ways of measuring the performance: a benchmark file for the concurrent insert of the create method and a function in the Jupyter Notebook which prints the explain output to see the difference in time and number of rows scanned for the indexed queries.

## Algorithmic Principles and Trade-offs

These improvements fulfill the third outcome of finding potential algorithmic principles and their trade-offs. The problem was the way the record number was assigned at the application level, which in the case of concurrent access could cause two creates to get the same number and overwrite each other. I have changed this to use an atomic find and update to get the sequence number and have a unique index on the record number field to ensure that no duplicates can be inserted. This shifted the correctness of the old scan and check to O(1) operations. Also, I have added indexes on the button filters to avoid scanning the whole collection when doing selective queries. These changes have trade-offs: the atomic counter has an extra write on create for the constant-time guarantee and the indexes have write and storage overhead for avoiding collection scans. This fulfills the requirement of the outcome to make informed decisions about design choices based on trade-offs. I found that a failure in creating a record here, with the relatively low complexity of the method, had a small enough probability of missing a record number in order to avoid duplicates.

## Benchmark Results

The data to back up those statements is provided by the benchmark. The first one is from the benchmark file for the create method: when inserting 1,000 documents at the same time, there were 507 duplicates with the old application-level assignment and 0 with the atomic counter. The atomic counter was also about 1.8 ms faster on each insert, which is a secondary benefit; the main benefit is correctness.

![Concurrent insert duplicate benchmark](Media/Artifact-2-Insert-Dupe.png)

The next part is the explain call for the button-filter indexes. All queries were looking through all 10,000 records even if they didn't need to return that many. Once indexed, the number of records looked at becomes equal to the number of records returned for the selective filters but remains 10,000 for button-four since that will always return everything. Also notice that after indexing the time taken for the selective filters became about 0 ms except for button-one where it stayed at 7 ms due to the index being used on that particular explain. The performance improvement is not very significant for these sizes, but the number of records examined does not look at all the records when using a selective filter, which will be important when scaling as the collection grows.

![Index explain output](Media/Artifact-2-Index.png)

## Outcome Four: Techniques and Integrity

I addressed the fourth outcome by selecting established, well-justified techniques (optimistic concurrency control and the database management system's own ability to enforce uniqueness) that provide legitimate integrity benefits rather than increasing the overall complexity of the database. The secure nature of my solution is achieved by isolating the counter and having a unique index enforce consistency. Integrity does not rely on each code path updating a common variable correctly, thus maintaining integrity at all times. This artifact enhancement does not address outcome one's collaborative environments or outcome two's professional communications beyond the documentation here; those outcomes are addressed by other artifact enhancements.

## Feedback and Iteration

The feedback originally received on this artifact enhancement encouraged the inclusion of data to support my assertions on improved speeds and functionality. As such, the explain method and benchmark files exist to show why specific changes were made and their overall impact on querying a fairly robust dataset.

## Reflection

My primary takeaway was that removing the one-slot mutex I originally built was much more difficult than actually building my finalized solution. At the time, I had an idea for how to solve the problem without considering all possible vectors, but I have since come to realize that I should be focusing on determining what a given mechanism protects against, and what costs will occur if it fails rather than simply establishing whether or not a given mechanism will work under normal circumstances.