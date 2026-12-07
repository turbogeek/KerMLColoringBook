package AliceDraft {
    private import ScalarValues::*;

    struct Fan;
    struct Blade;
    struct Frog;
    struct Cooler {
        feature fan;
        feature blades : Blade;
        feature readings : Real;
        feature owner : Frog;
    }
}
