package PhrasebookLight {
    private import ScalarValues::*;
    // a value with no identity
    attribute def Bearing {
        attribute degrees : Real [1];
    }
    // things, and the parts they own
    part def Lamp { attribute watts : Real [1]; }
    part def Lighthouse {
        part lamp : Lamp [1];
        attribute beam : Bearing [1];
    }
    // a behavior and its steps, in order
    action def Shine {
        action warmUp;
        action sweep;
        first warmUp then sweep;
    }
    // a function and a predicate
    calc def Reach {
        in height : Real [1];
        return : Real [1] = height * 1.2;
    }
    constraint def Bright {
        in watts : Real [1];
        watts > 100.0
    }
}
