package CalculatorCay {
    private import ScalarValues::*;
    private import RealFunctions::sqrt;
    private import RealFunctions::round;
    private import NaturalFunctions::ToString;
    private import StringFunctions::Length;
    // operators: the library does the math
    struct Trip {
        feature miles : Natural [1] = (13 + 1) * 3;
        feature even : Boolean [1] = miles % 2 == 0;
        feature far : Boolean [1] = miles > 40 and even;
        feature hours : Real [1] = miles / 6.0;
    }
    // named functions: import them first
    struct Island {
        feature side : Real [1] = 3.0;
        feature across : Real [1] = sqrt(2.0) * side;
        feature roughly : Integer [1] = round(across);
    }
    // strings: + joins them, Length counts letters
    struct Sign {
        feature stop : Natural [1] = 15;
        feature words : String [1] =
            "Calculator Cay, stop " + ToString(stop);
        feature letters : Natural [1] = Length(words);
    }
}
