---- MODULE Contract ----
\* sync: bddc3fcd92071453f0b04533b12ccbee77d388b0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@bddc3fc
\* anchor accepted: verification/model.k:5@bddc3fc
\* anchor post: verification/model.k:5@bddc3fc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,9,10,17,18,19}
Observed == {1,9,10,17,18,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@bddc3fc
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
