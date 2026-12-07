package CallUpPapers {
    doc /* Orders from Colonel Kernel */
    private import ScalarValues::*;

    // ROOT: structure, no meaning yet
    namespace KernelHill {
        comment orders /* Report at dawn. */
    }
    alias HQ for KernelHill;

    // CORE: meaning by classification
    classifier Recruit {
        feature name : String;
    }
    classifier Frog specializes Recruit;
    classifier Engineer specializes Recruit;

    // KERNEL: patterns from the library
    struct Squad {
        composite feature members : Recruit [3..5];
        feature leader : Frog [1];
    }
    behavior ReportForDuty {
        in feature who : Recruit;
    }
}
