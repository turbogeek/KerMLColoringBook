package BaseIsland {
    private import ScalarValues::*;

    // Objects take up space
    struct Island :> Objects::Body;
    struct Lighthouse :> Objects::Body;
    struct Beach :> Objects::Surface;
    struct Pier :> Objects::Body;
    struct Deck;

    // Anything gives self and that
    struct Ferry {
        feature name : String;
        feature me : Ferry = self;
        composite feature deck : Deck [1] {
            feature onFerry : Ferry = that;
        }
        step trips : Crossing [*]
            subsets enactedPerformances;
    }

    // a Performance has performers, successors, suboccurrences
    behavior Boarding;
    behavior Crossing {
        feature ferry : Ferry [1]
            subsets performers;
        feature nextCrossing : Crossing [0..1]
            subsets successors;
        composite step boarding : Boarding [1]
            subsets suboccurrences;
    }

    // space links between objects
    struct Harbor {
        composite feature land : Island [1];
        composite feature light : Lighthouse [1];
        composite feature sand : Beach [1];
        composite feature pier : Pier [1];
        connector :Occurrences::InsideOf
            from light to land;
        connector :Occurrences::MatesWith
            from pier to sand;
    }

    // an assoc is a Link; an assoc struct is a LinkObject
    assoc Route {
        end [*] feature origin : Island;
        end [*] feature destination : Island;
    }
    assoc struct Charter {
        end [*] feature boat : Ferry;
        end [*] feature port : Island;
        var feature fare : Real;
    }
}
