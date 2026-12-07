package K14Words {
    private import ScalarValues::*;
    private import Collections::*;
    private import VectorValues::*;
    private import VectorFunctions::*;
    struct Lamp {
        feature on : Boolean [1];
        feature label : String [1];
    }
    struct Shelf {
        feature width : Real [1];
        feature half : Rational [1];
        feature books : Natural [1];
        feature floor : Positive [1];
    }
    struct Pocket {
        feature marbles : Bag [1];
        feature stickers : Set [1];
    }
    struct Recipe {
        feature steps : List [1];
        feature grid : Array [1] {
            feature redefines dimensions = (2, 3);
        }
        feature index : Map [1];
    }
    struct Kite {
        feature wind : CartesianThreeVectorValue [1] =
            CartesianThreeVectorOf((3.0, 0.0, 1.0));
    }
}
