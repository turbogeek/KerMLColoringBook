package K13Examples {
    private import ScalarValues::*;
    private import Clocks::*;
    private import Triggers::*;
    // 1. Grandma's oven timer (K6 steps)
    behavior Bake;
    behavior BakeCornbread {
        composite step bake : Bake [1];
        feature done : TimeSignal [1] = TriggerAfter(25.0, self);
    }
    // 2. How long was the game? (K11 performances)
    struct Player;
    behavior Game {
        feature players : Player [4];
        feature minutes : Real [1] = DurationOf(self);
    }
    // 3. The swamp warming alarm (K5 var features)
    struct Swamp {
        var feature temp : Real [1];
    }
    behavior Alarm {
        in feature swamp : Swamp [1];
        feature tooWarm : ChangeSignal [1] =
            TriggerWhen({ swamp.temp > 30.0 },
                self);
    }
}
