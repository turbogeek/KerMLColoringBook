package K8Words {
    struct Kid;
    struct Ball;
    assoc Friendship {
        end feature a : Kid;
        end feature b : Kid;
    }
    assoc Catch {
        end [*] feature thrower : Kid;
        end [0..1] feature catcher : Kid;
    }
    assoc struct Game {
        end feature home : Kid;
        end feature away : Kid;
        var feature score : ScalarValues::Natural;
    }
    struct Park {
        feature ann : Kid;
        feature ben : Kid;
        feature captain : Kid;
        connector pals : Friendship from ann to ben;
        connector : Friendship (a ::> ann, b ::> ben);
        binding captain = ann;
    }
    behavior Throw { out ball : Ball; }
    behavior CatchIt { in ball : Ball; }
    behavior PlayCatch {
        composite step toss : Throw;
        composite step grab : CatchIt;
        succession flow toss.ball to grab.ball;
    }
}
