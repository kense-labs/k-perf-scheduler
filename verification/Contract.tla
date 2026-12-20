---- MODULE Contract ----
\* sync: 546617db0ca96cf9ed78d9477bd86607a4e9da2c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@546617d
\* anchor accepted: verification/model.k:5@546617d
\* anchor post: verification/model.k:5@546617d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,10,11,12}
Observed == {6,7,8,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@546617d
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
