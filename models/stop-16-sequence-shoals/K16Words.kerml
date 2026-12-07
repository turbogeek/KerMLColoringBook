package K16Words {
    private import ScalarValues::*;
    private import Collections::List;
    private import SequenceFunctions::size;
    private import SequenceFunctions::head;
    private import ControlFunctions::*;
    // sequence, index, flat
    struct Row {
        feature row : Natural [3] ordered = (1, 2, 3);
        feature second : Natural [0..1] = (10, 20, 30)#(2);
        feature flat : Natural [*] ordered nonunique = ((1, 2), 3);
    }
    // sequence and collection functions
    struct Count {
        feature n : Natural [1] = size((4, 5, 6));
        feature top : Natural [0..1] = head((4, 5, 6));
        feature basket : List [1];
        feature items : Natural [1] = CollectionFunctions::size(basket);
    }
    // bodies, arrows, select and collect
    struct Pick {
        feature plusOne : Natural [*] ordered nonunique = (1, 2, 3)->collect {in x : Natural; x + 1};
        feature big : Natural [*] ordered nonunique = (3, 8, 12)->select {in x : Natural; x > 5};
        feature big2 : Natural [*] ordered nonunique = (3, 8, 12).?{in x : Natural; x > 5};
        feature twice : Natural [*] ordered nonunique = (3, 8, 12).{in x : Natural; x * 2};
    }
    // control: and, ??
    struct Safe {
        feature n : Natural [1] = 4;
        feature ok : Boolean [1] = n > 0 and 12 / n > 2;
        feature pick : Natural [1] = (4, 5)#(9) ?? 0;
    }
    // occurrences: the very same one?
    struct Boat;
    struct Ferry {
        feature a : Boat [1];
        feature b : Boat [1];
        feature same : Boolean [1] = a === b;
    }
}
