---- MODULE Contract ----
\* sync: a625b1caae9cf61c4b7cf9d2aed5478199b2e348
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a625b1c
\* anchor accepted: verification/model.k:5@a625b1c
\* anchor post: verification/model.k:5@a625b1c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,6,7,10}
Observed == {2,3,6,7,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a625b1c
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
