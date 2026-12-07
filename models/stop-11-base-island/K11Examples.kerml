package K11Examples {
    private import ScalarValues::*;

    // 1. The pickleball court: a surface with lines on it (K11, K4)
    struct Court :> Objects::Surface {
        composite feature baseline : Line [2];
        composite feature kitchenLine : Line [2];
    }
    struct Line :> Objects::Curve;

    // 2. Who plays the rally? (K11, K6)
    struct Player {
        feature name : String;
        step rallies : Rally [*] subsets enactedPerformances;
    }
    behavior Serve;
    behavior Return;
    behavior Rally {
        feature server : Player [1] subsets performers;
        feature receiver : Player [1] subsets involvedObjects;
        composite step serve : Serve [1];
        composite step back : Return [1];
        succession serve then back;
    }

    // 3. Where is the Baron? (K11, K8)
    struct Heron :> Objects::Body;
    struct Marsh :> Objects::Body;
    struct Watch {
        composite feature marsh : Marsh [1];
        feature baron : Heron [1];
        connector :Occurrences::OutsideOf from baron to marsh;
    }
}
