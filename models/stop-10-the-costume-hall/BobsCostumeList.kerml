package BobsCostumeList {
    private import ScalarValues::*;
    struct Guest {
        feature costume : String;
        feature checkedAtDoor : Boolean;
    }
    struct Frog :> Guest;
    struct Heron :> Guest;
}
