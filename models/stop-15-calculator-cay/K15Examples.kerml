package K15Examples {
    private import ScalarValues::*;
    private import NaturalFunctions::ToString;
    // 1. Grandma scales the cornbread
    function Scale {
        in cups : Real [1];
        in guests : Natural [1];
        return : Real [1] = cups * guests / 4.0;
    }
    // 2. Calling the pickleball score
    struct Call {
        feature us : Natural [1] = 7;
        feature them : Natural [1] = 4;
        feature words : String [1] = ToString(us) + "-" + ToString(them);
    }
    // 3. The swamp warming alarm
    function ToFahrenheit {
        in c : Real [1];
        return : Real [1] = c * 1.8 + 32.0;
    }
    predicate TooWarm {
        in c : Real [1];
        ToFahrenheit(c) > 86.0
    }
}
