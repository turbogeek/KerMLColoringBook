package K8Examples {
    private import ScalarValues::*;

    // 1. Doubles partners at pickleball
    struct Player;
    assoc Partnership {
        end [0..1] feature left : Player;
        end [0..1] feature right : Player;
    }
    struct Court {
        feature bob : Player [1];
        feature alice : Player [1];
        connector team : Partnership from bob to alice;
    }

    // 2. The swamp pump and its pipe
    struct Pump { out feature waterOut : Real; }
    struct Pond { in feature waterIn : Real; }
    struct Swamp {
        composite feature pump : Pump [1];
        composite feature pond : Pond [1];
        binding pump.waterOut
            = pond.waterIn;
    }

    // 3. The Baron's two names
    struct Bird;
    struct Heron :> Bird;
    struct Town {
        feature baron : Heron [1];
        feature tallFrog : Heron [1];
        binding baron = tallFrog;
    }
}
