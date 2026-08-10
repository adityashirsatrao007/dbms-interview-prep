# Research Notes & Link Library

Curated sources gathered during research (URLs verified accessible). Bookmark these — they are the *authoritative* backup for every claim in this repo.

## Theory Courses (the real foundation)

| Source | Link | What it gives you |
|---|---|---|
| CMU 15-445/645 Database Systems | https://15445.courses.cs.cmu.edu/ | Andy Pavlo's undergrad DB internals course — storage, B+trees, query exec, transactions |
| CMU lecture slides (fall 2024) | https://15445.courses.cs.cmu.edu/fall2024/schedule.html | Downloadable slides for offline grinding |
| MIT 6.5830 Database Systems | https://dsg.csail.mit.edu/6.5830/ | Graduate version, research-paper based (prof. Sam Madden) |
| Stanford CS145 | https://cs145-fa19.github.io/ | Practical SQL + design + scaling |
| Stanford CS245 | https://cs245.stanford.edu/ | Principles of data-intensive systems |
| Berkeley CS186 | https://cs186berkeley.net/ | Hands-on SQL + DB internals with labs |

## SQL Practice Platforms

| Platform | Link | Why |
|---|---|---|
| LeetCode SQL 50 | https://leetcode.com/studyplan/top-sql-50/ | The canonical SQL interview grind |
| StrataScratch | https://www.stratascratch.com/ | Real FAANG SQL questions |
| HackerRank SQL | https://www.hackerrank.com/domains/sql | Structured difficulty ladder |
| SQLZoo | https://sqlzoo.net/ | Interactive, instant execution |
| Mode SQL Tutorial | https://mode.com/sql-tutorial/ | Best free *analytics* SQL course (window fns) |

## PostgreSQL Internals

- MVCC docs — https://www.postgresql.org/docs/current/mvcc.html
- Use The Index, Luke! — https://use-the-index-luke.com/ (the indexing bible; also MySQL/Oracle/SQL Server)
- Citus blog — https://www.citusdata.com/blog/ (PG performance, sharding)
- depesz EXPLAIN walkthroughs — https://www.depesz.com/tag/explain/

## MySQL / InnoDB

- InnoDB locking docs — https://dev.mysql.com/doc/refman/8.0/en/innodb-locking.html (record/gap/next-key locks)
- Percona blog — https://www.percona.com/blog/ (perf, deadlocks, InnoDB internals)

## NoSQL & Distributed

- Apache Cassandra docs — https://cassandra.apache.org/doc/latest/
- DynamoDB whitepaper (2007) — https://www.allthingsdistributed.com/files/amazon-dynamo-sosp2007.pdf (consistent hashing origin)
- Redis docs — https://redis.io/docs/
- MongoDB manual — https://www.mongodb.com/docs/manual/ + free University courses https://university.mongodb.com/
- Jepsen consistency analyses — https://jepsen.io/consistency (rigorous consistency-model breakdowns)

## System Design & Engineering Blogs

- system-design-primer — https://github.com/donnemartin/system-design-primer
- Stripe engineering blog — https://stripe.dev/blog
- Airbnb engineering — https://medium.com/airbnb-engineering

## Blogs / Books that build intuition

- Let's Build a Simple Database — https://cstack.github.io/db_tutorial/ (build a SQLite clone in C; B-tree + paging in your head)
- DDIA learning notes — https://github.com/keyvanakbary/learning-notes/blob/master/books/designing-data-intensive-applications.md (Martin Kleppmann summary)
- Database Internals (Alex Petrov) notes site — https://www.databass.dev/ (B-trees, LSM trees)

## Self-test loop (interview week)

1. Read a doc here → write the SQL/answer from memory → check against `sql/` scripts and docs.
2. Solve 5+ LeetCode SQL problems daily from the Top SQL 50.
3. Re-derive one theory diagram (B+ tree insert, precedence graph, 2PL phases) per day on a whiteboard.
4. Read one section of DDIA notes per day for the distributed-database round.
5. Explain every diagram in `diagrams/` out loud — teaching is the true test.