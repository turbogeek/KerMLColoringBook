package DataReef {
    private import ScalarValues::*;
    private import Collections::*;
    private import VectorValues::*;
    private import VectorFunctions::*;
    // scalar values: pick the narrowest type that fits
    struct Pearl;
    struct Reef {
        feature name : String [1];
        feature open : Boolean [1];
        feature pearls : Natural [1];
        feature depth : Real [1];
    }
    // collections: values that hold other values
    struct Vault {
        feature sack : Bag [1];
        feature necklace : List [1] {
            feature redefines elements : Pearl;
        }
        feature labels : Set [1];
        feature tray : Array [1] {
            feature redefines dimensions = (3, 4);
        }
        feature drawers : List [0..*];
    }
    // vectors: three numbers that point somewhere
    struct Chart {
        feature spot : CartesianThreeVectorValue [1] =
            CartesianThreeVectorOf((12.0, -4.0, -20.0));
    }
}
