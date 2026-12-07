package BobsClocks {
    private import ScalarValues::*;
    struct Tower {
        var feature hour : Integer [1];
    }
    struct Harbor {
        var feature hour : Integer [1];
    }
    behavior Meeting {
        feature startHour : Integer [1];
        feature endHour : Integer [1];
    }
}
