---- MODULE Contract ----
\* sync: c61be9c956e969dbeeca8bccbdd6ad4775d9299b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c61be9c
\* anchor accepted: verification/model.k:5@c61be9c
\* anchor post: verification/model.k:5@c61be9c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,8,9,10,11,14,15,16,17}
Observed == {2,3,4,5,8,9,10,11,14,15,16,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c61be9c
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
