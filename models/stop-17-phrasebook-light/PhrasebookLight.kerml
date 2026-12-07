package PhrasebookLight {
    private import ScalarValues::*;
    // a value with no identity
    datatype Bearing {
        feature degrees : Real [1];
    }
    // things, and the parts they own
    struct Lamp { feature watts : Real [1]; }
    struct Lighthouse {
        composite feature lamp : Lamp [1];
        feature beam : Bearing [1];
    }
    // a behavior and its steps, in order
    behavior Shine {
        step warmUp;
        step sweep;
        succession warmUp then sweep;
    }
    // a function and a predicate
    function Reach {
        in height : Real [1];
        return : Real [1] = height * 1.2;
    }
    predicate Bright {
        in watts : Real [1];
        watts > 100.0
    }
}
