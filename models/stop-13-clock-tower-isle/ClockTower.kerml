package ClockTower {
    private import ScalarValues::*;
    private import Clocks::*;
    private import Triggers::*;
    // a tower clock is a BasicClock: its currentTime is a Real
    struct TowerClock :> BasicClock;
    struct Tower {
        composite feature clock : TowerClock [1];
        var feature strikes : Integer [1];
    }
    // a meeting timed by the tower's clock
    behavior Meeting {
        in feature tower : Tower [1];
        feature redefines localClock = tower.clock;
        feature began : Real [1] = TimeOf(self);
        feature lasted : Real [1] = DurationOf(self);
    }
    // three ways to be woken up
    behavior Watch {
        in feature tower : Tower [1];
        feature thirteen : ChangeSignal [1] =
            TriggerWhen({ tower.strikes == 13 }, self);
        feature noon : TimeSignal [1] =
            TriggerAt(12.0, self, tower.clock);
        feature soon : TimeSignal [1] =
            TriggerAfter(5.0, self);
    }
    // where things are: the island is a frame of reference
    struct Island :> SpatialFrames::CartesianSpatialFrame {
        composite feature tower : Tower [1];
    }
}
