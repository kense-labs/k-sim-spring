---- MODULE Contract ----
\* sync: 83b66ae1a8a07a4150e223b24d11e5fcd6f8b53c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@83b66ae
\* anchor accepted: verification/model.k:5@83b66ae
\* anchor post: verification/model.k:5@83b66ae
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8}
Observed == {5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@83b66ae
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
