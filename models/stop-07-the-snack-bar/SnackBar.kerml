package SnackBar {
    private import ScalarValues::*;
    private import SequenceFunctions::size;

    struct Frog {
        feature massG : Real;
        feature invited : Boolean;
    }
    struct Heron;
    struct Snack {
        feature priceCoins : Natural;
    }

    function Vend {
        in coins : Natural;
        return snack : Snack [0..1];
    }
    function Change {
        in paid : Natural;
        in price : Natural;
        return : Natural;
        paid - price
    }
    predicate MayEnter {
        in frog : Frog;
        frog.invited
    }
    struct Bar {
        feature capacity : Natural;
        feature guests : Frog [*];
        feature herons : Heron [*];
        inv { size(guests) <= capacity }
        inv false { size(herons) > 0 }
    }
    feature bob : Frog;
    feature bobGetsIn : Boolean = MayEnter(bob);
}
