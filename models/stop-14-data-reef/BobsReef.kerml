package BobsReef {
    private import ScalarValues::*;
    struct Shell;
    struct Reef {
        feature pearls : Integer [1];
        feature x : Real [1];
        feature y : Real [1];
        feature z : Real [1];
        feature shelves : Shell [0..*];
    }
}
