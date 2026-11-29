# Starry dendrite

![Snowflake generated from a SQL query result](flake.svg)

**Idea:** I wanted it to look like a real ice crystal, with branches at 60° and irregular feathering.

**SQL decision:** A recursive CTE generates 28 branches, a small custom random number generator adds irregularity and the `AVG() OVER` window function smooths the outline.

SQL techniques: recursive CTE, window functions, CASE, JOIN, UNION ALL.
