package SequenceShoals {
    private import ScalarValues::*;
    private import SequenceFunctions::size;
    private import ControlFunctions::*;
    // a sequence: values in a row, counted from 1
    struct Shoals {
        feature depths : Real [5] ordered nonunique =
            (1.5, 0.5, 2.0, 0.25, 3.0);
        feature third : Real [0..1] = depths#(3);
        feature bars : Natural [1] = size(depths);
    }
    // control functions take a body: { in d; ... }
    struct Survey {
        feature shoals : Shoals [1];
        feature shallow : Real [0..*] ordered nonunique =
            shoals.depths->select {in d : Real; d < 1.0};
        feature total : Real [1] =
            shoals.depths->reduce {in a : Real; in b : Real; a + b};
        feature wet : Boolean [1] =
            shoals.depths->forAll {in d : Real; d > 0.0};
        feature plan : String [1] = if wet ? "swim" else "walk";
        feature mark : Real [1] = shoals.third ?? 0.0;
    }
}
