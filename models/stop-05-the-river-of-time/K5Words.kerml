package K5Words {
    private import ScalarValues::*;

    struct Salami {
        const feature brand : String;
        var feature lengthCm : Real;
        portion feature thickSlice : Salami [1] :> timeSlices;
        portion feature thinSlice : Salami [1] :> snapshots;
        portion feature heel : Salami [1] :> spaceSlices;
    }
    struct Log {
        portion feature morning : Log [1] :> timeSlices;
        portion feature evening : Log [1] :> timeSlices;
        connector :Occurrences::HappensBefore from morning to evening;
        feature began = Clocks::TimeOf(self);
    }
    feature aSalami : Salami [1];
    feature firstBite chains aSalami.startShot;
    feature lastBite chains aSalami.endShot;
}
