package SwampCooler {
    private import ScalarValues::*;

    struct Blade;
    struct Fan {
        composite feature blades : Blade [3..5] ordered;    // first to last
    }
    struct Pad;                                             // a wet reed pad
    struct Frog {
        feature name : String;
    }
    struct Cooler {
        composite feature fan : Fan [1];                    // scrapped with the cooler
        composite feature pads : Pad [2];
        feature owner : Frog [0..1];                        // the owner lives on
        feature readings : Real [*] ordered nonunique;      // 21.5 twice is fine
        feature fanBlades : Blade [3..5] chains fan.blades; // a drawer in a drawer
    }
    feature serialNo : String [1] featured by Cooler;       // whose dresser: Cooler
}
