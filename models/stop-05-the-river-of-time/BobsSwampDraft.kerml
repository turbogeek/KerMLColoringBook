package BobsSwampDraft {
    private import ScalarValues::*;

    struct Swamp {
        feature name : String;
        feature celsius : Real;
        feature heaterOn : Boolean;
    }
    feature theSwamp : Swamp [1];
}
