package SwampNight {
    private import ScalarValues::*;

    struct Swamp {
        const feature name : String;
        var feature celsius : Real;
        var feature heaterOn : Boolean;

        portion feature day : Swamp [1] :> timeSlices;
        portion feature night : Swamp [1] :> timeSlices;
        portion feature warmSpell : Swamp [1] :> timeSlices {
            const feature redefines heaterOn = true;
        }
        portion feature nineOClock : Swamp [1] :> snapshots;

        connector :Occurrences::HappensJustBefore from day to night;
        connector :Occurrences::HappensDuring from warmSpell to night;
        connector :Occurrences::HappensDuring from nineOClock to warmSpell;

        feature warmFor = Clocks::DurationOf(warmSpell);
    }
    feature theSwamp : Swamp [1];
}
