package K17Examples {
    private import ScalarValues::*;
    // 1. Grandma's cornbread (stop 6), in KerML
    behavior Cornbread {
        step mix;
        step bake;
        succession mix then bake;
    }
    // 2. The snack bar bouncer (stop 7), in KerML
    predicate Plump {
        in weight : Real [1];
        weight > 2.0
    }
    // 3. Alice's swamp cooler (stop 4), in KerML
    struct Fan;
    struct Cooler {
        composite feature fan : Fan [1];
        feature level : Real [1];
    }
}
