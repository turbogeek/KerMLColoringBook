package K4Examples {
    private import ScalarValues::*;

    /* Example 1, ordered + nonunique (K4) + datatype (K3) + subsets (K2): the frog choir. */
    datatype Note {
        feature pitch : String;
    }
    struct Choir {
        feature song : Note [*] ordered nonunique;
        feature opening : Note [0..4] ordered nonunique :> song;
    }

    /* Example 2, composite + chains (K4) + struct (K3) + multiplicity (K1): the pickleball bag. */
    struct Ball;
    struct Paddle;
    struct Pocket {
        composite feature balls : Ball [0..6];
    }
    struct Bag {
        composite feature pockets : Pocket [2];
    }
    struct Player {
        feature paddle : Paddle [1];
        composite feature bag : Bag [1];
        feature allBalls : Ball [0..12] chains bag.pockets.balls;
    }

    /* Example 3, inherited features + featured by (K4) + :> and :>> (K2) + struct (K3): the Baron is a dinosaur. */
    struct Claw;
    struct Feather;
    struct Fish;
    struct Dinosaur {
        composite feature claws : Claw [3..4];
        composite feature feathers : Feather [*];
    }
    struct Bird :> Dinosaur {
        composite feature :>> feathers [1..*];
    }
    struct Heron :> Bird;
    feature fish : Fish [*] featured by Heron;
    feature baron : Heron [1];
    feature baronsClaws chains baron.claws;
}
