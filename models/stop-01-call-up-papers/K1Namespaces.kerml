package KernelHill {
    private import ScalarValues::*;

    namespace Barracks {
        doc /* Bunks only. Names, no meaning. */
    }

    classifier Recruit {
        feature name : String;
    }
    classifier Frog specializes Recruit;

    struct Squad {
        feature leader : Frog [1];
        composite feature members : Recruit [3..5];
    }

    alias S for Squad;
}

package HQ {
    feature onDuty : KernelHill::Squad;
}
