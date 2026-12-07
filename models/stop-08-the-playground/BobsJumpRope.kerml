package BobsJumpRope {
    struct Kid {
        feature partner : Kid [0..1];
    }
    struct Playground {
        feature ann : Kid;
        feature ben : Kid;
        feature cat : Kid;
    }
}
