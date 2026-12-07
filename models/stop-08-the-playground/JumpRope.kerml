package JumpRope {
    private import ScalarValues::*;

    struct Handle;
    struct Kid {
        feature hand : Handle [0..1];
    }
    struct Rope {
        composite feature leftHandle : Handle [1];
        composite feature rightHandle : Handle [1];
    }
    assoc struct Turning {
        end [0..1] feature left : Kid;
        end [0..1] feature right : Kid;
        var feature turns : Natural;
    }
    struct Playground {
        composite feature rope : Rope [1];
        feature ann : Kid [1];
        feature ben : Kid [1];
        feature cat : Kid [1];
        connector turning : Turning
            from ann to ben;
        binding ann.hand = rope.leftHandle;
        binding ben.hand = rope.rightHandle;
    }
}
