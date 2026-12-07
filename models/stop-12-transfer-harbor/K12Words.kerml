package K12Words {
    private import ScalarValues::*;
    struct Letter;
    struct Box {
        out feature outTray : Letter [0..*];
        in feature inTray : Letter [0..*];
    }
    struct Office {
        composite feature a : Box [1];
        composite feature b : Box [1];
        flow a.outTray to b.inTray;
        flow airmail of l : Letter from a.outTray to b.inTray;
        flow note : Transfers::MessageTransfer from b.outTray to a.inTray;
    }
    behavior Write { out letter : Letter [1]; }
    behavior Read { in letter : Letter [1]; }
    behavior Correspond {
        composite step write : Write [1];
        composite step read : Read [1];
        succession flow write.letter to read.letter;
    }
    behavior Ping {
        composite step send : Transfers::SendPerformance;
        composite step hear : Transfers::AcceptPerformance;
    }
    behavior Waiting :> StatePerformances::StatePerformance;
    behavior Laps {
        composite step loop : ControlPerformances::LoopPerformance;
    }
    behavior Count {
        private import
            FeatureReferencingPerformances::*;
        composite step bump
            : FeatureWritePerformance;
    }
}
