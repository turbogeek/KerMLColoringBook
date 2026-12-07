package BaronsCensus {
    classifier Food;
    classifier Frog :> Food;
    classifier Temperature;
    classifier Pond {
        feature frogs : Frog [*];
        feature temp : Temperature;
    }
}
