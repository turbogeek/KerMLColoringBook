package K7Examples {
    private import ScalarValues::*;

    // 1. Game point at pickleball
    predicate IsGamePoint {
        in serving : Natural;
        in receiving : Natural;
        serving >= 10 and serving > receiving
    }
    feature tenNine : Boolean = IsGamePoint(10, 9);

    // 2. The swamp thermometer
    function CtoF {
        in c : Real;
        return : Real;
        c * 9 / 5 + 32
    }
    struct Swamp {
        var feature tempC : Real;
        feature tempF : Real = CtoF(tempC);
        inv { tempC < 30 }
    }

    // 3. The snack shelf
    struct Snack;
    struct Shelf {
        feature slots : Natural;
        feature snacks : Snack [*] ordered;
        inv { SequenceFunctions::size(snacks)
          <= slots }
        bool isEmpty { SequenceFunctions::isEmpty(snacks) }
    }
}
