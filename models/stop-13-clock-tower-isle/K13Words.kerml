package K13Words {
    private import ScalarValues::*;
    private import Clocks::*;
    private import Triggers::*;
    struct Sundial :> Clock;
    struct Stopwatch :> BasicClock;
    behavior Nap {
        feature redefines localClock : Stopwatch;
    }
    behavior Race {
        feature began : Real [1] = TimeOf(self, universalClock);
        feature took : Real [1] = DurationOf(self);
    }
    struct Kettle {
        var feature temp : Real [1];
    }
    behavior Tea {
        in feature kettle : Kettle [1];
        feature boiled : ChangeSignal [1] =
            TriggerWhen({ kettle.temp >= 100.0 }, self);
        feature steeped : TimeSignal [1] = TriggerAfter(3.0, self);
        feature four : TimeSignal [1] = TriggerAt(16.0, self);
    }
    struct Pond :> SpatialFrames::SpatialFrame;
    struct Map :> SpatialFrames::CartesianSpatialFrame;
}
