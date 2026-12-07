package K6Examples {
    private import ScalarValues::*;

    // 1. A point of pickleball
    behavior Serve;
    behavior Hit;
    behavior Point {
        out winner : Natural;
        composite step serve : Serve;
        composite step rally : Hit [1..*] ordered;
        succession serve then rally;
    }

    // 2. Tadpole to frog, as something that happens
    struct Frog {
        var feature hasLegs : Boolean;
        var feature hasTail : Boolean;
    }
    behavior GrowLegs { inout frog : Frog; }
    behavior LoseTail { inout frog : Frog; }
    behavior Metamorphosis {
        inout frog : Frog;
        composite step growLegs : GrowLegs;
        composite step loseTail : LoseTail;
        succession growLegs then loseTail;
    }

    // 3. Grandma's jalapeno cornbread
    behavior Chop;
    behavior Mix;
    behavior Bake;
    behavior MakeCornbread {
        composite step mix : Mix;
        composite step bake : Bake;
        succession mix then bake;
    }
    behavior MakeJalapenoCornbread :> MakeCornbread {
        composite step chop : Chop;
        succession chop then mix;
    }
}
