package GrandmasHouse {
    private import ScalarValues::*;
    classifier Grandma {
        feature name : String;
        private feature dentures;
    }
    classifier Grandkid specializes Grandma {
        feature myName redefines name;
    }
}
