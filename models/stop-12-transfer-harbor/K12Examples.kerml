package K12Examples {
    private import ScalarValues::*;

    // 1. Grandma's cornbread: batter flows from bowl to pan (K12, K6)
    struct Batter;
    behavior Mix { out batter : Batter [1]; }
    behavior Bake { in batter : Batter [1]; }
    behavior MakeCornbread {
        composite step mix : Mix [1];
        composite step bake : Bake [1];
        succession flow mix.batter to bake.batter;
    }

    // 2. The serve: a ball moves from one paddle to the other (K12, K8)
    struct Ball;
    struct Paddle {
        out feature hit : Ball [0..1];
        in feature catch : Ball [0..1];
    }
    struct Court {
        composite feature left : Paddle [1];
        composite feature right : Paddle [1];
        flow serve of b : Ball from left.hit to right.catch;
    }

    // 3. Loretta's alarm: a message to the Colonel (K12, K7)
    struct Alarm;
    behavior Warn {
        in feature alarm : Alarm [1];
        composite step beep : Transfers::SendPerformance {
            in feature redefines payload = alarm;
        }
    }
}
