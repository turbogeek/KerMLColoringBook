// Mini state machines: states and transitions
package MiniStates {
    private import Metaobjects::SemanticMetadata;
    private import StatePerformances::StatePerformance;
    private import Occurrences::HappensBefore;

    abstract behavior Machine;
    abstract step machines : Machine [0..*] nonunique;
    abstract behavior State :> StatePerformance;
    abstract step states : State [0..*] nonunique;
    abstract succession transitions : HappensBefore [0..*] nonunique;

    metaclass <machine> MachineKeyword :> SemanticMetadata {
        :>> baseType = machines meta KerML::Feature;
    }
    metaclass <state> StateKeyword :> SemanticMetadata {
        :>> baseType = states meta KerML::Feature;
    }
    metaclass <transition> TransitionKeyword :> SemanticMetadata {
        :>> baseType = transitions meta KerML::Feature;
    }
}

package LampStates {
    private import MiniStates::*;

    #machine behavior Beacon {
        #state step dark;
        #state step warming;
        #state step sweeping;
        #transition succession first dark then warming;
        #transition succession first warming then sweeping;
        #transition succession first sweeping then dark;
    }
}
