package CostumeHall {
    private import ScalarValues::*;

    metaclass Costume {
        feature theme : String;
    }
    metaclass Checked;
    metaclass <guest> GuestTag;
    metaclass DanceStep {
        subsets annotatedElement : KerML::Behavior;
        subsets annotatedElement : KerML::Step;
    }

    struct Bird;
    struct Frog;
    struct Heron :> Bird {
        @Costume { theme = "frog"; }
    }
    #guest struct Ann {
        @Checked;
    }
    behavior Hop {
        @DanceStep;
    }
    metadata Checked about Frog;

    package Door {
        private import KerML::*;
        public import CostumeHall::*[@Costume];
    }
}
