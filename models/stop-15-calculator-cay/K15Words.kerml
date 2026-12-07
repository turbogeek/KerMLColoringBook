package K15Words {
    private import ScalarValues::*;
    private import RealFunctions::sqrt;
    private import RealFunctions::floor;
    private import RealFunctions::round;
    private import RealFunctions::sum;
    private import TrigFunctions::pi;
    private import TrigFunctions::cos;
    private import TrigFunctions::deg;
    private import StringFunctions::Length;
    private import NaturalFunctions::ToString;
    struct Cake {
        feature slices : Natural [1] = 2 + 3 * 2;
    }
    struct Pie {
        feature slices : Natural [1] = (2 + 3) * 2;
    }
    struct Share {
        feature each : Rational [1] = 7 / 2;
        feature left : Integer [1] = 7 % 2;
    }
    struct Tank {
        feature side : Real [1] = sqrt(16.0);
        feature low : Integer [1] = floor(2.7);
        feature near : Integer [1] = round(2.7);
    }
    struct Wheel {
        feature half : Real [1] = deg(pi);
        feature level : Real [1] = cos(0.0);
    }
    struct Lamp {
        feature on : Boolean [1] = true;
        feature off : Boolean [1] = not on;
        feature one : Boolean [1] = on xor off;
    }
    struct Tag {
        feature name : String [1] = "Tally" + " the seahorse";
        feature size : Natural [1] = Length(name);
    }
    struct Badge {
        feature n : Natural [1] = 15;
        feature label : String [1] = "No. " + ToString(n);
    }
    struct Bill {
        feature total : Real [1] = sum((1.5, 2.0, 3.25));
    }
}
