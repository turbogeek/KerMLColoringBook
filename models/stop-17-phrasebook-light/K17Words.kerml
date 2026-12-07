package K17Words {
    private import ScalarValues::*;
    datatype Bearing;
    class Voyage;
    struct Lamp;
    behavior Shine;
    function Reach { in h : Real [1]; return : Real [1] = h * 1.2; }
    predicate Bright { in w : Real [1]; w > 100.0 }
    assoc struct Cable {
        end feature lampA : Lamp [1];
        end feature lampB : Lamp [1];
    }
    metaclass Keeper;
    struct Lighthouse {
        composite feature lamp : Lamp [1];
    }
}
