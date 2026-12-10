# HW2 Theory — Answers

Question text copied from Elmasri & Navathe, 6th ed. Page refs give printed page (PDF page).
If AI is used, disclose the prompt(s) before the answer.

- [ ] Chapter 15: 15.29 15.30
- [ ] Chapter 16: 16.2 16.10 16.11 16.14
- [ ] Chapter 17: 17.1 17.6 17.11 17.15 17.17
- [ ] Chapter 18: 18.1 18.2 18.3 18.7
- [ ] Chapter 19: 19.1 19.2 (only SPJ) 19.3 19.4 19.5 19.7
- [ ] Chapter 21: 21.1 21.2 21.4 21.6 21.7 21.9
- [ ] Chapter 22: 22.1 22.3 22.8 22.11
- [ ] Chapter 23: 23.1 23.2 23.3 23.5 23.6


## Chapter 15 — Basics of Functional Dependencies and Normalization for Relational Databases

> Exercises, textbook p. 539–540 (PDF p. 568–569).

---

#### 15.29

> Consider the following relations for an order-processing application database
> at ABC, Inc.
>
> ORDER (O#, Odate, Cust#, Total_amount)
> ORDER_ITEM (O#, I#, Qty_ordered, Total_price, Discount%)
>
> Assume that each item has a different discount. The Total_price refers to one
> item, Odate is the date on which the order was placed, and the Total_amount is
> the amount of the order. If we apply a natural join on the relations
> ORDER_ITEM and ORDER in this database, what does the resulting relation
> schema look like? What will be its key? Show the FDs in this resulting
> relation. Is it in 2NF? Is it in 3NF? Why or why not? (State assumptions, if
> you make any.)

**AI prompt (if any):**

**Answer:**



---

#### 15.30

> Consider the following relation:
>
> CAR_SALE (Car#, Date_sold, Salesperson#, Commission%, Discount_amt)
>
> Assume that a car may be sold by multiple salespeople, and hence {Car#,
> Salesperson#} is the primary key. Additional dependencies are
>
> Date_sold → Discount_amt and
> Salesperson# → Commission%
>
> Based on the given primary key, is this relation in 1NF, 2NF, or 3NF? Why or
> why not? How would you successively normalize it completely?

**AI prompt (if any):**

**Answer:**



## Chapter 16 — Relational Database Design Algorithms and Further Dependencies

> Review Questions, textbook p. 576 (PDF p. 605).

---

#### 16.2

> What is meant by the completeness and soundness of Armstrong's inference
> rules?

*Reused from HW1 (16.2).*

**AI prompt (if any):**

**Answer:**

**Soundness:** Any dependency inferable from the known set of functional
dependencies, F, will hold in every valid relation state of R that satisfies F.
That is, any dependency derived using the Armstrong rules from F will hold.

**Completeness:** Applying the Armstrong rules repeatedly until no new
functional dependencies are discovered will always produce the entire set of
derivable dependencies. That is, they allow us to find the closure $F^+$ of a
set of dependencies.

In notation: soundness is $F \vdash X \to Y \Rightarrow F \models X \to Y$;
completeness is $F \models X \to Y \Rightarrow F \vdash X \to Y$.


---

#### 16.10

> What is the lossless (or nonadditive) join property of a decomposition? Why
> is it important?

*Reused from HW1 (16.10).*

**AI prompt (if any):**

**Answer:**

If a relation R is decomposed into smaller relations, the decomposition has the
non-additive join property if the natural join of all the fragments yields the
exact original relation R.

That is, for a decomposition $D = \{R_1, R_2, \ldots, R_m\}$ of R, with respect
to a set of dependencies F on R, the property holds if for every relation state
$r$ of $R$ that satisfies $F$:

$$\ast(\pi_{R_1}(r), \pi_{R_2}(r), \ldots, \pi_{R_m}(r)) = r$$

If the property holds, then the spurious tuple problem will never occur.


---

#### 16.11

> Between the properties of dependency preservation and losslessness, which
> one must definitely be satisfied? Why?

**AI prompt (if any):**

**Answer:**



---

#### 16.14

> What types of constraints are inclusion dependencies meant to represent?

*Reused from HW1 (16.14).*

**AI prompt (if any):**

**Answer:**

Inclusion dependencies represent *interrelational* constraints, which cannot be
expressed as functional or multivalued dependencies because they relate
attributes across relations:

1. Foreign key / referential integrity constraints.
2. Class/subclass (superclass/subclass) relationships, which likewise have no
   formal definition in terms of functional, multivalued, or join dependencies.

Formally, $R.X < S.Y$ requires $\pi_X(r(R)) \subseteq \pi_Y(s(S))$: every
X-value appearing in R must also appear as a Y-value in S.


## Chapter 17 — Disk Storage, Basic File Structures, and Hashing

> Review Questions, textbook p. 625–626 (PDF p. 654–655).

---

#### 17.1

> What is the difference between primary and secondary storage?

**AI prompt (if any):**

**Answer:**

Primary storage 

---

#### 17.6

> What are the components of a disk block address?

**AI prompt (if any):**

**Answer:**

- Cylinder number: The set of tracks at the same radius on every platter surface. Where to move the arm.
- Track number (surface number): Which track within the cylinder, i.e., which platter surface/head.
- Block number: Which block within that track.

Many modern drives instead use a single Logical Block Address (LBA), a number
from 0 to n, which the drive controller maps to (cylinder, track, block).

---

#### 17.11

> What is the difference between a file organization and an access method?

**AI prompt (if any):**

**Answer:**



---

#### 17.15

> Discuss the advantages and disadvantages of using (a) an unordered file, (b)
> an ordered file, and (c) a static hash file with buckets and chaining. Which
> operations can be performed efficiently on each of these organizations, and
> which operations are expensive?

**AI prompt (if any):**

**Answer:**

(a) Unordered file:

(b) Ordered file:

(c) Static hash file with buckets and chaining:



---

#### 17.17

> What is the difference between the directories of extendible and dynamic
> hashing?

**AI prompt (if any):**

**Answer:**



## Chapter 18 — Indexing Structures for Files

> Review Questions, textbook p. 671 (PDF p. 700).

---

#### 18.1

> Define the following terms: indexing field, primary key field, clustering
> field, secondary key field, block anchor, dense index, and nondense (sparse)
> index.

**AI prompt (if any):**

**Answer:**

- Indexing field:
- Primary key field:
- Clustering field:
- Secondary key field:
- Block anchor:
- Dense index:
- Nondense (sparse) index:



---

#### 18.2

> What are the differences among primary, secondary, and clustering indexes?
> How do these differences affect the ways in which these indexes are
> implemented? Which of the indexes are dense, and which are not?

**AI prompt (if any):**

**Answer:**



---

#### 18.3

> Why can we have at most one primary or clustering index on a file, but
> several secondary indexes?

**AI prompt (if any):**

**Answer:**



---

#### 18.7

> How does a B-tree differ from a B+-tree? Why is a B+-tree usually preferred
> as an access structure to a data file?

**AI prompt (if any):**

**Answer:**



## Chapter 19 — Algorithms for Query Processing and Optimization

> Review Questions, textbook p. 723–724 (PDF p. 752–753).

---

#### 19.1

> Discuss the reasons for converting SQL queries into relational algebra
> queries before optimization is done.

**AI prompt (if any):**

**Answer:**



---

#### 19.2 (only SPJ)

> Discuss the different algorithms for implementing each of the following
> relational operators and the circumstances under which each algorithm can
> be used: SELECT, JOIN, PROJECT, ~~UNION, INTERSECT, SET DIFFERENCE,
> CARTESIAN PRODUCT~~.

*Assignment says only SPJ: SELECT, PROJECT, JOIN.*

**AI prompt (if any):**

**Answer:**

- SELECT:

- PROJECT:
1. Scan the file 
2.
- JOIN:



---

#### 19.3

> What is a query execution plan?

**AI prompt (if any):**

**Answer:**



---

#### 19.4

> What is meant by the term heuristic optimization? Discuss the main
> heuristics that are applied during query optimization.

**AI prompt (if any):**

**Answer:**



---

#### 19.5

> How does a query tree represent a relational algebra expression? What is
> meant by an execution of a query tree? Discuss the rules for transformation
> of query trees and identify when each rule should be applied during
> optimization.

**AI prompt (if any):**

**Answer:**



---

#### 19.7

> What is meant by cost-based query optimization?

**AI prompt (if any):**

**Answer:**



## Chapter 21 — Introduction to Transaction Processing Concepts and Theory

> Review Questions, textbook p. 772–773 (PDF p. 801–802).

---

#### 21.1

> What is meant by the concurrent execution of database transactions in a
> multiuser system? Discuss why concurrency control is needed, and give
> informal examples.

*Ref: §21.1 (PDF p. 773)*

**AI prompt (if any):**

**Answer:**

Multiple transactions executing at overlapping times in the same system. On a
single CPU their operations are *interleaved*; with multiple CPUs they may run in
parallel.

Concurrency control is needed because how the transactions overlap may cause
errors or lead to an invalid state if their execution is not controlled.

Examples ($r_i(X)$ / $w_i(X)$ = transaction $T_i$ reads / writes $X$):

- Lost update: $r_1(X), r_2(X), w_1(X), w_2(X)$. Both read the same value; $T_2$'s
  write overwrites $T_1$'s update, which is lost.
- Temporary update (dirty read): $w_1(X), r_2(X)$, then $T_1$ aborts. $T_2$ has
  read a value that never officially existed.
- Incorrect summary: $T_2$ sums several items while $T_1$ updates some of them,
  so the sum mixes values from before and after the update.
- Unrepeatable read: $r_1(X), w_2(X), r_1(X)$. $T_1$ reads two different values
  for the same item.

---

#### 21.2

> Discuss the different types of failures. What is meant by catastrophic failure?

*Ref: §21.1 (PDF p. 773)*

**AI prompt (if any):**

**Answer:**

Failures are generally classified as transaction, system, and media failures.
Common types of failures are:
1. Computer failure (system crash): some hardware, software, or network error occurs.
2. Transaction or system error: an error is raised in a transaction (e.g., division by zero, integer overflow, or invalid parameters).
3. Local errors or exception conditions: the transaction itself detects a condition and cancels (programmed abort), e.g., trying to pay from an empty bank account.
4. Concurrency control enforcement: the concurrency control system aborts a transaction (serializability violation or deadlock).
5. Disk failure: blocks are lost due to a read/write malfunction or head crash.
6. Physical problems and catastrophes: power failure, fire, flood, theft, sabotage, overwriting disks by mistake.

Catastrophic failures are types 5 and 6. They damage the stored database itself, so
recovery requires restoring from an archived backup and redoing from the backed-up log.

---

#### 21.4

> Draw a state diagram and discuss the typical states that a transaction goes
> through during execution.

*Ref: §21.2 (PDF p. 780)*

**AI prompt (if any):**

**Answer:**

```
                  Read/Write
                   +-----+
                   |     |
Begin              v     |   End                              Commit
transaction --> [Active]-+-----------> [Partially Committed] ---------> [Committed]
                   |                            |                            |
                   | Abort                      | Abort                      |
                   v                            v                            v
               [Failed] <-----------------------+                     [Terminated]
                   |                                                         ^
                   +---------------------------------------------------------+
```

- Active: Transaction is running, reads/writes are happening.
- Partially Committed: transaction has ended, but recovery and concurrency control checks need to happen (e.g., recording changes in the log).
- Committed: Executed successfully, all changes made permanent.
- Failed: A check failed or the transaction was aborted while active; its writes must be rolled back.
- Terminated: Transaction has left the system.

---

#### 21.6

> Discuss the atomicity, durability, isolation, and consistency preservation
> properties of a database transaction.

*Ref: §21.3 (PDF p. 783)*

**AI prompt (if any):**

**Answer:**

ACID
- Atomicity: A transaction is a single logical unit; either all of its operations are successfully executed or none of them are. Enforced by the recovery subsystem.
- Consistency preservation: A transaction executed completely and without interference must take a DB from one consistent state to another. Responsibility of the programmer and the integrity constraints.
- Isolation: A transaction must execute as if it were the only transaction on the system, with no interference from concurrent transactions. Enforced by the concurrency control subsystem.
- Durability: Changes are permanent once committed; failures must never cause a committed transaction to be lost. Enforced by the recovery subsystem.

---

#### 21.7

> What is a schedule (history)? Define the concepts of recoverable, cascadeless,
> and strict schedules, and compare them in terms of their recoverability.

*Ref: §21.4 (PDF p. 784)*

**AI prompt (if any):**

**Answer:**

A schedule is an ordering of the operations of one or more transactions, such that the operations of
each transaction appear in the schedule in the same order that they appeared in their transaction.
Operations from different transactions may be interleaved.

A recoverable schedule is a schedule for which, once a transaction is committed, it is never necessary to roll that transaction back. A schedule is recoverable if no transaction $T$ in it commits until every transaction $T'$
that has written an item $T$ reads has committed.

A cascadeless schedule is a schedule that never causes a cascading rollback,
that is, an uncommitted transaction being rolled back solely because it read from another
transaction that was rolled back. A schedule is cascadeless if every transaction only reads items written by committed transactions.
Some recoverable schedules are not cascadeless.

A strict schedule is one in which transactions can neither read nor write a data item $X$ until the last transaction that wrote $X$ has committed (or aborted).

$\text{Strict} \subset \text{Cascadeless} \subset \text{Recoverable}$: all strict schedules are cascadeless and all cascadeless schedules are recoverable.

Strict schedules are the easiest to recover (undoing a write just restores the before-image of $X$), then cascadeless,
then recoverable (which may still need cascading rollbacks).

---

#### 21.9

> What is a serial schedule? What is a serializable schedule? Why is a serial
> schedule considered correct? Why is a serializable schedule considered
> correct?

*Ref: §21.5 (PDF p. 788)*

**AI prompt (if any):**

**Answer:**

A serial schedule is a schedule that performs no interleaving among its transactions: for every
transaction $T$, all operations of $T$ are executed consecutively.

A schedule is serializable if it is equivalent to some serial schedule of the same $n$ transactions.

Schedules can be equivalent under either conflict equivalence or view equivalence:
- Conflict equivalence: the relative order of every pair of *conflicting* operations
  (different transactions, same item, at least one a write) is the same in both schedules.
  This is the one typically used.
- View equivalence: each read reads the value produced by the same write in both
  schedules, and the final write of each item is by the same transaction.

Every serial schedule is correct because each transaction is assumed to preserve consistency
when executed on its own, and with no interleaving there is no interference between transactions.
(Different serial orders may give different results, but all are considered correct.)

Every serializable schedule is correct because it is equivalent to a serial schedule, so it has the same effect.

## Chapter 22 — Concurrency Control Techniques

> Review Questions, textbook p. 803 (PDF p. 832).

---

#### 22.1

> What is the two-phase locking protocol? How does it guarantee
> serializability?

**AI prompt (if any):**

**Answer:**

A transaction follows the two-phase locking protocol if all locks are acquired before
any unlocks are issued. That is, it has two phases: an expanding phase where locks can be acquired but not released, and a shrinking phase where locks can be released but not acquired.

If every transaction in a schedule follows two-phase locking, then the schedule is guaranteed to be (conflict) serializable.

Why: define each transaction's *lock point* as the moment it acquires its last lock. If
$T_i$ and $T_j$ conflict on $X$ with $T_i$ first, then $T_i$ released its lock on $X$ before
$T_j$ acquired it, so $\text{lockpoint}(T_i) < \text{lockpoint}(T_j)$. Every edge
$T_i \to T_j$ in the precedence graph therefore goes from an earlier lock point to a later one,
so the graph has no cycles, and the schedule is equivalent to the serial schedule ordered by lock points.

2PL does not prevent deadlock, and it can limit concurrency.

---

#### 22.3

> Discuss the problems of deadlock and starvation, and the different
> approaches to dealing with these problems.

**AI prompt (if any):**

**Answer:**

Deadlock occurs when each transaction in a set of two or more transactions is waiting on some 
lock that is held by some other member of that set.

Deadlock can be avoided by requiring that transactions acquire all locks they need in advance,
as in conservative 2PL, but this is often not practical.

Other options include those based on transaction timestamps. 
These options may cause needless aborts even when no deadlock is occurring.
- Wait-die: When transaction A is attempting to acquire a lock which is held by transaction B:
if $TS(A) < TS(B)$ (A is older), A is allowed to wait; otherwise A is aborted (dies) and
restarted later with the same timestamp.
- Wound-wait: When transaction A is attempting to acquire a lock which is held by transaction B:
if $TS(A) < TS(B)$ (A is older), B is aborted (wounded) and restarted later with the same timestamp; otherwise A may wait.

Other options not based on timestamps:
- No waiting: Transactions always abort if they cannot acquire a lock. This causes even more needless aborts.
- Cautious waiting: A waits on B only if B is not blocked itself; otherwise A is aborted.
This is deadlock-free and reduces needless aborts, but still has some.

Deadlock detection is sometimes a better solution, especially when loads are light.
Maintain a wait-for graph with a node for each active transaction and an edge $T_i \to T_j$
whenever $T_i$ is waiting for a lock held by $T_j$; a deadlock exists if and only if the graph has a cycle.
This can have a high performance cost depending on how often we check for cycles.
After detecting a cycle we do victim selection to find a transaction to abort. Typically this 
is younger transactions as they have less to rollback.

Timeouts: if a transaction ever waits for more than a system defined time, abort it. Very simple to implement, very low overhead.

Deadlock can also be avoided by using concurrency techniques that do not rely on locks, such as
timestamp ordering.

Starvation occurs when a transaction cannot proceed for an indefinite amount of time due to waiting
for other transactions to release locks. This occurs when the waiting queue/scheme is unfair and can be fixed by using a fair scheme such as:
- A FIFO queue.
- A priority queue where waiting also increases your priority.

Starvation can also occur due to victim selection always selecting the same victim. This can be solved by:
- The wait-die or wound-wait schemes: an aborted transaction restarts with its *original*
  timestamp, so it eventually becomes the oldest transaction and is no longer aborted.
- Priority being increased every abort.

---

#### 22.8

> Discuss the timestamp ordering protocol for concurrency control. How does
> strict timestamp ordering differ from basic timestamp ordering?

**AI prompt (if any):**

**Answer:**

The timestamp ordering protocol orders the transactions so that the equivalent
serial schedule has the transactions in order of their timestamps.

The protocol ensures that conflicting operations on each item are executed in
the order of their transactions' timestamps. To achieve this it associates two timestamp values with each
database item $X$:
- $\text{read\_TS}(X)$: the TS of the youngest transaction that has successfully read $X$.
- $\text{write\_TS}(X)$: the TS of the youngest transaction that has successfully written $X$.

Basic timestamp ordering:

a. When $T$ issues $\text{write\_item}(X)$: if $\text{read\_TS}(X) > TS(T)$ or $\text{write\_TS}(X) > TS(T)$,
abort and roll back $T$ and resubmit it with a new timestamp. Otherwise, do the write and set $\text{write\_TS}(X) = TS(T)$.

b. When $T$ issues $\text{read\_item}(X)$: if $\text{write\_TS}(X) > TS(T)$, abort and roll back $T$ (resubmit with a new timestamp).
Otherwise, execute the read and set $\text{read\_TS}(X) = \max(TS(T), \text{read\_TS}(X))$.

Basic TO guarantees conflict serializability because it rejects any conflicting operation that would
execute out of timestamp order. It is deadlock-free, but it can cause cascading rollbacks when a
transaction that others read from is rolled back, and the schedules produced are not guaranteed to be recoverable.

Strict timestamp ordering:
Ensures that the schedules are both strict and (conflict) serializable.
If $T$ issues $\text{read\_item}(X)$ or $\text{write\_item}(X)$ with $TS(T) > \text{write\_TS}(X)$, the operation is
delayed until the transaction $T'$ with $TS(T') = \text{write\_TS}(X)$ (the one that wrote $X$) has committed or aborted.
This cannot deadlock, because $T$ only ever waits for older transactions.


---

#### 22.11

> How do optimistic concurrency control techniques differ from other
> concurrency control techniques? Why are they also called validation or
> certification techniques? Discuss the typical phases of an optimistic
> concurrency control method.

**AI prompt (if any):**

**Answer:**

Optimistic techniques do not perform any checking while a transaction is running,
as other techniques (locking, timestamp ordering) do. Updates are made to local copies, not directly to the database.

They are called validation (or certification) techniques because they involve a validation phase after a transaction
has executed, to check whether it violated serializability and decide whether to abort it or apply its updates.

Typically they occur in three phases:
- Read phase: Read committed data from the database and perform the transaction's updates on local copies.
- Validation phase: Check whether applying the updates would violate serializability. When validating
  transaction $A$, for each transaction $B$ that is either committed or also validating, one of the following must be true:
  1. $B$ completed its write phase before $A$ started its read phase.
  2. $A$ starts its write phase after $B$ completes its write phase, and $\text{read\_set}(A) \cap \text{write\_set}(B) = \emptyset$.
  3. $(\text{read\_set}(A) \cup \text{write\_set}(A)) \cap \text{write\_set}(B) = \emptyset$, and $B$ completes its
     read phase before $A$ completes its read phase.
- Write phase: If validation passed, apply the updates to the DB and commit; otherwise discard them
  and restart the transaction.

It works well when there is low interference between transactions, as it has low overhead; with
high interference, many transactions are restarted.


## Chapter 23 — Database Recovery Techniques

> Review Questions, textbook p. 828 (PDF p. 857).

---

#### 23.1

> Discuss the different types of transaction failures. What is meant by
> catastrophic failure?

**AI prompt (if any):**

**Answer:**

(Same question as 21.2.) Failures are classified as transaction, system, and media failures:
1. Computer failure (system crash).
2. Transaction or system error (e.g., division by zero, bad parameters).
3. Local errors or exception conditions detected by the transaction (programmed abort).
4. Concurrency control enforcement (aborted for a serializability violation or deadlock).
5. Disk failure.
6. Physical problems and catastrophes (fire, power failure, theft, sabotage).

A catastrophic failure (types 5 and 6) is severe enough that the database on disk is damaged, so it
cannot be recovered except from a backup copy: restore the archived backup, then redo committed
operations from the backed-up log. For non-catastrophic failures (types 1–4), the on-disk database is
intact, and recovery undoes/redoes operations using the online system log.

---

#### 23.2

> Discuss the actions taken by the read_item and write_item operations on a
> database.

**AI prompt (if any):**

**Answer:**

read_item(X)
1. Find the address of the block containing X.
2. Read that block into main memory if it is not already there.
3. Copy the value of X into a variable.

Read may also create a log record [read_item, T, X], depending on the recovery protocol being used. 

write_item(x)
1. Find the address of the block containing X.
2. Read that block into main memory if it is not already there.
3. Copy the value of X from the variable into X in the buffer.
4. Write the block back to storage (this may happen at some later time)

Write also creates a log record containing some of [write_item, T, X, old_value, new_value]
based on what recovery protocol is being used. 

---

#### 23.3

> What is the system log used for? What are the typical kinds of entries in a
> system log? What are checkpoints, and why are they important? What are
> transaction commit points, and why are they important?

**AI prompt (if any):**

**Answer:**

The system log is used to track the operations of transactions that affect the database. It ensures that
a DBMS can recover from a failure by reading the log and UNDOing/REDOing operations.

Typical entries:
- $[\text{start\_transaction}, T]$
- $[\text{write\_item}, T, X, \text{old\_value}, \text{new\_value}]$
- $[\text{read\_item}, T, X]$
- $[\text{commit}, T]$
- $[\text{abort}, T]$

A checkpoint is a record $[\text{checkpoint}, \text{list of active transactions}]$ written to the log
periodically, at a point when the DBMS has written out all modified buffers to disk. Any transaction whose
$[\text{commit}, T]$ entry is before the checkpoint already has its writes on disk, so it will not need to be
redone after a crash. This limits how much of the log must be processed during recovery.

A transaction's commit point is when all its operations that access the database have executed successfully
and the effect of all of them has been recorded in the log. The transaction then writes $[\text{commit}, T]$ to the log
(force-writing the log to disk) and moves from the partially committed state to the committed state.

Commit points are important because they are the point at which a transaction's effect must be permanent. After a
crash, transactions with $[\text{commit}, T]$ in the log are redone if needed, and transactions with
$[\text{start\_transaction}, T]$ but no commit are rolled back.

---

#### 23.5

> What are the before image (BFIM) and after image (AFIM) of a data item?
> What is the difference between in-place updating and shadowing, with
> respect to their handling of BFIM and AFIM?

**AI prompt (if any):**

**Answer:**

The before-image of a data item is the value of the item before it was updated. 
The after-image of a data item is the value of the item after it was updated.

In-place updating writes the buffer back to the same location on disk, overwriting the
before-image of the item with the after-image. The BFIM is therefore lost from the database, so it must be
recorded in the log and force-written to disk *before* it is overwritten (write-ahead logging, WAL),
so that the update can be undone.

Shadowing writes an updated buffer at a different location in secondary storage, so
both the before- and after-images are kept on disk. The BFIM does not need to be logged for undo, since the
old version is still on disk.

---

#### 23.6

> What are UNDO-type and REDO-type log entries?

**AI prompt (if any):**

**Answer:**

A REDO-type log entry records the new value (AFIM) of the item being updated, so that if the operation needs
to be redone, the value exists in the log.

An UNDO-type log entry includes the old value (BFIM) of the item being updated, so that if the operation needs to
be undone, the value exists in the log.

UNDO/REDO recovery algorithms need both, so their $\text{write\_item}$ entries carry both the old and the new value.
