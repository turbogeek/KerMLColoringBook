package K9Words {
    struct Kid;
    package Elm { feature ann : Kid; }
    package Oak {
        feature ann : Kid;
        private feature diary : Kid;
        package Garden { feature gnome : Kid; }
    }
    package Mail {
        private import Elm::ann;
        private import Oak::Garden::*;
        feature addressee : Kid = ann;
        feature gift : Kid = gnome;
    }
    package Everything {
        private import Oak::**;
    }
    alias Annie for Elm::ann;
    feature far : Kid = $::K9Words::Oak::ann;
    package StructsOnly {
        private import KerML::*;
        public import Oak::**[@Structure];
    }
}
