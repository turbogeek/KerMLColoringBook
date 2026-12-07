package SwampCensus {
    private import ScalarValues::*;

    datatype Reading {                      // a value: no identity of its own
        feature celsius : Real;
    }
    struct Food;
    struct Frog {                           // an object: two frogs are two frogs
        feature name : String;
    }
    disjoint Frog from Food;                // never file a frog under Food
    struct Pond {
        composite feature frogs : Frog [*];
        feature readings : Reading [*];
    }
    assoc struct Residence {                // a link that is also an object
        end feature resident : Frog [1];
        end feature home : Pond [1];
    }
    class CensusDay;                        // happens every ten years
    behavior TakeCensus {
        in pond : Pond;
        out count : Natural;
    }
    function CountFrogs {
        in pond : Pond;
        return total : Natural;
    }
    predicate IsWarmer {
        in now : Reading;
        in last : Reading;
        now.celsius > last.celsius
    }
    metaclass CensusStamp;
}
