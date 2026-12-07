package K17Words {
    private import ScalarValues::*;
    attribute def Bearing;
    occurrence def Voyage;
    part def Lamp;
    action def Shine;
    calc def Reach { in h : Real [1]; return : Real [1] = h * 1.2; }
    constraint def Bright { in w : Real [1]; w > 100.0 }
    connection def Cable {
        end part lampA : Lamp [1];
        end part lampB : Lamp [1];
    }
    metadata def Keeper;
    part def Lighthouse {
        part lamp : Lamp [1];
    }
}
