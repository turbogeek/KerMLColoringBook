package K3Examples {
    private import ScalarValues::*;

    /* Example 1, datatype + struct (K3) + subsets (K2) + multiplicity (K1): the pond thermometer. */
    datatype Reading {
        feature celsius : Real;
    }
    struct Thermometer {
        feature log : Reading [*] ordered;
        var feature now : Reading [1] :> log;
    }

    /* Example 2, function + predicate (K3) + typed by (K2): the pizza oven. */
    struct Pizza {
        feature celsius : Real;
        feature slices : Natural;
    }
    function SliceCount {
        in pizza : Pizza;
        return count : Natural = pizza.slices;
    }
    predicate IsHot {
        in pizza : Pizza;
        pizza.celsius > 60.0
    }

    /* Example 3, assoc struct (K3) + disjoint (K2) + alias (K1): the pickleball match. */
    struct Team;
    struct Frog;
    disjoint Team from Frog;
    assoc struct Match {
        end feature home : Team [1];
        end feature away : Team [1];
        var feature score : Integer;
    }
    alias Game for Match;
}
