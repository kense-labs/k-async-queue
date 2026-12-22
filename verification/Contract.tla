---- MODULE Contract ----
\* sync: e71fc0f2b61cc35335fdbfffa6e13449a3f425b1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e71fc0f
\* anchor accepted: verification/model.k:5@e71fc0f
\* anchor post: verification/model.k:5@e71fc0f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,9,10,17,18,19,25}
Observed == {1,9,10,17,18,19,25}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e71fc0f
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
