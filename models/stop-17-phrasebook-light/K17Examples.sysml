package K17Examples {
    private import ScalarValues::*;
    // 1. Grandma's cornbread (stop 6), in SysML v2
    action def Cornbread {
        action mix;
        action bake;
        first mix then bake;
    }
    // 2. The snack bar bouncer (stop 7), in SysML v2
    constraint def Plump {
        in weight : Real [1];
        weight > 2.0
    }
    // 3. Alice's swamp cooler (stop 4), in SysML v2
    part def Fan;
    part def Cooler {
        part fan : Fan [1];
        attribute level : Real [1];
    }
}
