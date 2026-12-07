package K7Words {
    private import ScalarValues::*;

    struct Coin;
    struct Snack;
    function Vend {
        in coins : Coin [*];
        return snack : Snack [0..1];
    }
    function Double {
        in x : Integer;
        return : Integer;
        x * 2
    }
    predicate IsEven {
        in n : Integer;
        n % 2 == 0
    }
    struct Jar {
        feature cookies : Integer;
        feature limit : Integer;
        bool isFull { cookies == limit }
        inv { cookies <= limit }
        inv false { cookies < 0 }
    }
    feature twice : Integer = Double(21);
    expr tenIsEven : IsEven { in n = 10; }
}
