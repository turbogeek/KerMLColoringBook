package K5Examples {
    private import ScalarValues::*;

    // 1. The pickleball match
    struct Match {
        var feature score : Natural [2] ordered nonunique;
        portion feature games : Match [1..3] ordered :> timeSlices;
        portion feature matchPoint : Match [0..1] :> snapshots;
    }

    // 2. Tadpole to frog
    struct Frog {
        var feature hasLegs : Boolean;
        portion feature tadpoleDays : Frog [1] :> timeSlices {
            const feature :>> hasLegs = false;
        }
        portion feature grownUp : Frog [1] :> timeSlices;
        connector :Occurrences::HappensBefore from tadpoleDays to grownUp;
    }

    // 3. The Baron goes fishing
    struct Fish;
    struct Heron {
        var feature catch : Fish [0..1];
        portion feature wait : Heron [1] :> timeSlices;
        portion feature strike : Heron [1] :> snapshots;
        connector :Occurrences::HappensJustBefore from wait to strike;
    }
    feature baron : Heron [1];
    feature theStrike chains baron.strike;
}
