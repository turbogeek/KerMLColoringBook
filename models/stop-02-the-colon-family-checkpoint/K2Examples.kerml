package K2Examples {
    private import ScalarValues::*;

    /* Example 1, conjugation (K2) + directions (K1): boiling-frog alarm. */
    classifier Sensor {
        out feature temp : Real;
    }
    classifier Alarm ~ Sensor;
    struct Pot {
        feature probe : Sensor;
        feature siren : Alarm;
    }

    /* Example 2, subsets + redefines (K2) + multiplicity (K1): the pizza machine. */
    classifier Crust;
    classifier Topping;
    classifier Mozzarella specializes Topping;
    classifier Fly specializes Topping;
    struct PizzaMachine {
        feature crust : Crust[1];
        feature toppings : Topping[*];
        feature cheese : Topping[1] :> toppings;
    }
    struct FlyPizza :> PizzaMachine {
        feature :>> cheese : Mozzarella;
        feature crunch : Fly[1..3] :> toppings;
    }

    /* Example 3, references + disjoint (K2) + namespace and alias (K1): the court booking. */
    classifier Frog;
    classifier Heron;
    disjoint Frog from Heron;
    namespace Courts {
        classifier Game {
            feature players : Frog[2..4];
        }
        classifier Court {
            feature games : Game[*];
            feature nextGame : Game[0..1] ::> games;
        }
    }
    alias Booking for Courts::Court;
}
