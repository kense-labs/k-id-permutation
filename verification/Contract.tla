---- MODULE Contract ----
\* sync: cdcac6e6f8af6bdd2f4fb17b3df0020e4873eb4d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@cdcac6e
\* anchor accepted: verification/model.k:5@cdcac6e
\* anchor post: verification/model.k:5@cdcac6e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8,9,10,11,12,13,14,17}
Observed == {5,6,7,8,9,10,11,12,13,14,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@cdcac6e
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
