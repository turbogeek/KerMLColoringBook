package K6Words {
    struct Egg;
    struct Batter;

    behavior Whisk {
        in eggs : Egg [2];
        out batter : Batter;
    }
    behavior Pour;
    behavior Stir;

    behavior Pancakes {
        composite step whisk : Whisk;
        composite step pour : Pour;
        composite step stirAgain : Stir [0..1];
        step lumpy : ControlPerformances::DecisionPerformance;
        step ready : ControlPerformances::MergePerformance;
        succession whisk then lumpy;
        succession [1] lumpy then [0..1] stirAgain;
        succession [1] lumpy then [0..1] ready;
        succession [0..1] stirAgain then [1] ready;
        succession ready then pour;
    }
    behavior BlueberryPancakes :> Pancakes {
        composite step addBerries : Stir;
        succession whisk then addBerries;
        succession addBerries then pour;
    }
}
