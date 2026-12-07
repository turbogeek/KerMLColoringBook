package GrandmasCornbread {
    struct Cornmeal;
    struct Egg;
    struct Buttermilk;
    struct BakingPowder;
    struct Batter;
    struct Cornbread;

    behavior Preheat;
    behavior Mix {
        in meal : Cornmeal;
        in eggs : Egg [2];
        in milk : Buttermilk;
        in rise : BakingPowder;
        out batter : Batter;
    }
    behavior Bake {
        in batter : Batter;
        out bread : Cornbread;
    }
    behavior Taste;
    behavior AddHoney;
    behavior Serve;

    behavior MakeCornbread {
        in meal : Cornmeal;
        in eggs : Egg [2];
        in milk : Buttermilk;
        in rise : BakingPowder;
        out bread : Cornbread;

        composite step preheat : Preheat;
        composite step mix : Mix;
        composite step bake : Bake;
        composite step taste : Taste;
        step sweetEnough : ControlPerformances::DecisionPerformance;
        composite step addHoney : AddHoney [0..1];
        step ready : ControlPerformances::MergePerformance;
        composite step serve : Serve;

        succession preheat then bake;
        succession mix then bake;
        succession bake then taste;
        succession taste then sweetEnough;
        succession [1] sweetEnough then [0..1] addHoney;
        succession [1] sweetEnough then [0..1] ready;
        succession [0..1] addHoney then [1] ready;
        succession ready then serve;
    }
}
