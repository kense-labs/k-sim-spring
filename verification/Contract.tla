---- MODULE Contract ----
\* sync: d8f55af764ee217cdba00f585fd4bfb2017fcb65
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d8f55af
\* anchor accepted: verification/model.k:5@d8f55af
\* anchor post: verification/model.k:5@d8f55af
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8}
Observed == {5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d8f55af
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
