package BobsPapers {
    classifier Recruit;
    classifier Engineer :> Recruit;
    classifier Bob :> Engineer;
    classifier Squad {
        feature members : Recruit [*];
        feature leader : Recruit [0..1] :> members;
    }
    classifier BobsSquad :> Squad {
        feature bob : Bob [1] :> members;
        feature :>> leader = bob;
        feature photo ::> bob;
    }
}
