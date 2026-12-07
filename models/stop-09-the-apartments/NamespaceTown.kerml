package NamespaceTown {
    struct Kid;
    struct Letter;
    struct Parcel;

    package Elm {
        feature ann : Kid;
        feature ben : Kid;
        struct Bike;
    }
    package Oak {
        feature ann : Kid;
        feature cat : Kid;
        private feature diary : Letter;
    }
    package Lobby {
        public import Elm::*;
        public import Oak::cat;
        alias oakAnn for Oak::ann;
    }
    package Mailroom {
        private import Lobby::*;
        feature forBen : Kid = ben;
        feature forOakAnn : Kid = oakAnn;
        feature forElmAnn : Kid = Elm::ann;
    }
    package ParcelShelf {
        private import KerML::*;
        public import Elm::**[@Structure];
    }
}
