package BobsFerryLog {
    private import ScalarValues::*;
    struct Ferry {
        feature name : String;
        feature myself : Ferry;
        feature tripsMade : Crossing [*];
    }
    behavior Crossing {
        feature ferryUsed : Ferry [1];
        feature nextCrossing : Crossing [0..1];
        feature smallerTrips : Crossing [*];
    }
}
