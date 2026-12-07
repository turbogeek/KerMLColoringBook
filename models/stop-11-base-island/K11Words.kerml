package K11Words {
    private import ScalarValues::*;
    struct Frog;
    struct Lily;
    feature anyOld : Base::Anything [0..1];
    feature allFrogs : Frog [*] subsets Base::things;
    struct Pond {
        feature me : Pond = self;
        composite feature lily : Lily [*] {
            feature pond : Pond = that;
        }
        composite feature frog : Frog [*];
        composite feature water : Water [1];
        connector :Occurrences::InsideOf from frog to water;
    }
    struct Water :> Objects::Body;
    assoc Pals {
        end [*] feature left : Frog;
        end [*] feature right : Frog;
    }
    struct Tadpole :> Objects::Object;
    behavior Swim {
        feature swimmer : Frog [1] subsets performers;
    }
    behavior Hop {
        feature nextHop : Hop [0..1] subsets successors;
    }
    struct Lake :> Objects::Body;
    struct LilyPad :> Objects::Surface;
    struct Shore :> Objects::Curve;
    struct Spot :> Objects::Point;
}
