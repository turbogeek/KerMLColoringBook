package BobsCargo {
    struct Crate;
    struct Ship {
        feature hold : Crate [0..*];
    }
    struct Dock {
        feature bay : Crate [0..*];
    }
    struct Harbor {
        composite feature ship : Ship [1];
        composite feature dock : Dock [1];
        binding ship.hold = dock.bay;
    }
}
