package K4Words {
    private import ScalarValues::*;

    /* Word card snippets for portion, var and const (KerML 7.3.4.2). */
    class Life {
        portion feature childhood : Life;
    }
    struct Fan {
        var feature speed : Natural;
        const feature serial : String;
    }
}
