package TransferHarbor {
    private import ScalarValues::*;

    struct Crate;
    struct Ship {
        out feature hold : Crate [0..*];
    }
    struct Dock {
        in feature bay : Crate [0..*];
    }

    // a flow carries crates out of the ship and into the dock
    struct Harbor {
        composite feature ship : Ship [1];
        composite feature dock : Dock [1];
        flow unload of crate : Crate
            from ship.hold to dock.bay;
    }

    // a succession flow: load ends, the crate moves, sail starts
    behavior Shipping {
        composite step load { out crate : Crate [1]; }
        composite step sail { in crate : Crate [1]; }
        succession flow load.crate to sail.crate;
    }

    // a message: send it, then accept it
    behavior Mail {
        in feature letter : String;
        composite step post : Transfers::SendPerformance {
            in feature redefines payload = letter;
        }
        composite step pickUp : Transfers::AcceptPerformance;
        succession post then pickUp;
    }

    // a state from the library: entry, then do
    behavior OpenGate;
    behavior RingBell;
    behavior Docked :> StatePerformances::StatePerformance {
        composite step redefines entry : OpenGate;
        composite step redefines do : RingBell;
    }
    behavior HarborDay {
        composite step docked : Docked;
        composite step trip : Shipping;
        succession docked then trip;
    }
}
