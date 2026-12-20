---- MODULE Contract ----
\* sync: be08958f25a1ae9a1a6586069d26124b58a5e824
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@be08958
\* anchor accepted: verification/model.k:5@be08958
\* anchor post: verification/model.k:5@be08958
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,4}
Observed == {1,4}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@be08958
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
