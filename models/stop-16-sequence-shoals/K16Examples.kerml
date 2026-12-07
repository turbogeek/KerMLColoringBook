package K16Examples {
    private import ScalarValues::*;
    private import SequenceFunctions::size;
    private import ControlFunctions::*;
    // 1. Grandma's shopping list: add up a row of prices
    struct Shopping {
        feature prices : Real [*] ordered nonunique = (2.5, 1.25, 4.0);
        feature total : Real [1] = prices->reduce RealFunctions::'+';
        feature items : Natural [1] = size(prices);
    }
    // 2. The pickleball scorebook: a predicate over a sequence (stop 7)
    predicate GamePoint {
        in points : Natural [*] ordered nonunique;
        points->exists {in p : Natural; p >= 10}
    }
    struct Game {
        feature points : Natural [4] ordered nonunique = (7, 10, 3, 9);
        feature close : Boolean [1] = GamePoint(points);
    }
    // 3. Captain Newt's ferry: who has a ticket? (stop 11)
    struct Frog { feature ticket : Boolean [1]; }
    struct Ferry {
        feature passengers : Frog [*];
        feature paid : Frog [*] = passengers.?{in f : Frog; f.ticket};
        feature allPaid : Boolean [1] =
            passengers->forAll {in f : Frog; f.ticket};
    }
}
