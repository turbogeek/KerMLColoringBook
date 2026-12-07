package K1Examples {
    private import ScalarValues::*;

    /* Example 1, Root only: a mess hall with a posted note. */
    namespace MessHall {
        comment menu /* Flies on Friday. */
    }
    alias GreasySpoon for MessHall;

    /* Example 2, Core: the pickleball league roster. */
    classifier Player {
        feature name : String;
        feature rating : Real[0..1];
    }
    classifier Frog specializes Player;

    /* Example 3, all three layers: the swamp heater crew. */
    classifier Engineer specializes Player;
    struct HeaterCrew {
        composite feature techs : Engineer[2..4];
        feature chief : Frog[1];
    }
    behavior WarmTheSwamp {
        in feature target : Real;
    }
}
